# TrustEqub

An Equb record on the blockchain. Members pay each round's recipient directly, so no collector can disappear with a pool.

## Features
- Payment order set once and approved by every member
- "Paid" and "received" signed by the people involved
- Late payments recorded permanently
- Logistic regression (scikit-learn) predicts late payment and puts riskier members later

## Run it
1. Open remix.ethereum.org, create `Equb.sol`, compile.
2. In MetaMask choose the Sepolia test network and get free test ETH from a faucet.
3. Deploy with "Injected Provider". Inputs: contribution in birr, round length in days (use 0 for a demo).
4. Turn on GitHub Pages for this repository, open the page, paste the contract address.

## Limits
- The app does not move or verify real money.
- The model is trained on simulated data, so its scores are only a demonstration. Names and income stay in the organizer's browser. The random draw runs in the organizer's browser.
- Disputes are recorded but not yet voted on.

## Retrain the model
`pip install scikit-learn numpy` then `python train.py`. Upload `model.json` with the page.
