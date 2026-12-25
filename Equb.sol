// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// Records an Equb. It never holds money: members pay the recipient directly.
contract Equb {
    address public organizer;
    uint public contributionBirr;
    uint public roundLength;          // seconds
    address[] public members;
    address[] public order;           // who receives in each round
    uint public approvals;
    uint public round;                // 0 = not started
    uint public deadline;

    mapping(address => bool) public isMember;
    mapping(address => bool) public hasSupport;   // income or guarantor
    mapping(address => bool) public approved;
    mapping(address => uint) public lateCount;
    mapping(uint => mapping(address => bool)) public claimed;
    mapping(uint => mapping(address => bool)) public confirmed;

    event Recorded(string action, uint round, address member);

    constructor(uint _birr, uint _roundDays) {
        organizer = msg.sender;
        contributionBirr = _birr;
        roundLength = _roundDays * 1 days;
    }

    function addMember(address m, bool support) external {
        require(msg.sender == organizer, "Only organizer");
        require(order.length == 0, "Order already proposed");
        require(!isMember[m], "Already a member");
        isMember[m] = true;
        hasSupport[m] = support;
        members.push(m);
    }

    // Order can be proposed only once, so nobody can quietly change it.
    function proposeOrder(address[] calldata o) external {
        require(msg.sender == organizer, "Only organizer");
        require(order.length == 0 && members.length > 1, "Not allowed");
        require(o.length == members.length, "Include everyone");
        for (uint i = 0; i < o.length; i++) {
            require(isMember[o[i]], "Not a member");
            for (uint j = 0; j < i; j++) require(o[i] != o[j], "Duplicate");
            order.push(o[i]);
        }
    }

    function approveOrder() external {
        require(isMember[msg.sender] && order.length > 0, "Not allowed");
        require(!approved[msg.sender], "Already approved");
        approved[msg.sender] = true;
        approvals++;
        if (approvals == members.length) {
            round = 1;
            deadline = block.timestamp + roundLength;
        }
    }

    function recipient() public view returns (address) {
        require(round > 0 && round <= order.length, "Not active");
        return order[round - 1];
    }

    function markPaid() external {
        require(isMember[msg.sender] && msg.sender != recipient(), "Not allowed");
        claimed[round][msg.sender] = true;
        emit Recorded("paid", round, msg.sender);
    }

    function confirmReceived(address payer) external {
        require(msg.sender == recipient(), "Only recipient");
        require(claimed[round][payer], "Not marked paid");
        confirmed[round][payer] = true;
        emit Recorded("confirmed", round, payer);
    }

    // After the deadline anyone can close the round.
    function closeRound() external {
        address r = recipient();
        require(block.timestamp >= deadline, "Deadline not reached");
        for (uint i = 0; i < members.length; i++) {
            address m = members[i];
            if (m == r || confirmed[round][m]) continue;
            if (claimed[round][m]) emit Recorded("disputed", round, m);
            else { lateCount[m]++; emit Recorded("late", round, m); }
        }
        round++;
        deadline = block.timestamp + roundLength;
    }

    function getMembers() external view returns (address[] memory) { return members; }
    function getOrder() external view returns (address[] memory) { return order; }
}
