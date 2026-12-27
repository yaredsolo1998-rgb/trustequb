# TrustEqub

An Equb record on the blockchain with AI late-payment risk scoring.

- **Live app:** https://yaredsolo1998-rgb.github.io/trustequb/
- **Contract (Sepolia):** `0x44e524288Dc2837A3E3E836A946A143b9232F3E8`

## Problem
In a traditional Equb the collector can disappear with the money, favor friends on payout order, or change the notebook. Some members join without a steady income.

## Solution
- Members pay the recipient directly, so no collector holds a pool.
- The payout order is set once and every member must approve it.
- "Paid" and "received" are signed by the people involved.
- Late payments are recorded on-chain and cannot be erased.
- A logistic regression model estimates late-payment risk and gives riskier members later turns.

## Why blockchain
Members do not have to trust one person or one database to keep the history honest.

## Demo result
![Round 2: one late payment recorded](screenshot.png)

Three members joined. In round 1 one paid and was confirmed, and one did not pay. After closing the round, his record showed 1 late payment and his risk rose from 74% to 99%.

## Tech
Solidity, Remix, Sepolia, MetaMask, ethers.js, HTML/JavaScript, Python (scikit-learn), GitHub Pages.

## Limits
- The model is trained on **simulated data**; its scores are a demonstration only.
- The app does not move or verify real money.
- Names and income are saved only in the organizer's browser, so other visitors see wallet addresses and different scores.
- The random draw runs in the organizer's browser. Disputes are recorded but not voted on.

## Next steps
Backend and database, dispute voting, verified guarantors, and training on real consented data.
# TrustEqub

An Equb record on the blockchain with AI late-payment risk scoring.

- **Live app:** https://yaredsolo1998-rgb.github.io/trustequb/
- **Contract (Sepolia):** `0x44e524288Dc2837A3E3E836A946A143b9232F3E8`

## Problem
A collector can disappear with the money, favor friends on payout order, or change the records. Some members join without a steady income.

## Solution
- Members pay the receiver directly, so no collector holds the money.
- The payout order is set once and all members approve it.
- "Paid" and "received" are signed by the people involved.
- Late payments are recorded on-chain and can't be erased.
- AI estimates late-payment risk and gives riskier members later turns.

## Demo result
![Round 2: one late payment recorded](round%202.png)

One member didn't pay in round 1. It was recorded, and his risk rose from 74% to 99%.

## Tech
Solidity, Sepolia, MetaMask, ethers.js, HTML/JavaScript, Python (scikit-learn), GitHub Pages.

## Limits
- The AI is trained on simulated data.
- The app records payments but doesn't move real money.
- Names and income are saved only in the organizer's browser.
- The random draw runs in the organizer's browser, and there is no dispute voting yet.
