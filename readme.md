# ⛓️ Personal Portfolio – ETH Time Lock Smart Contract

This repository contains the smart contract for **Task 4: Personal Portfolio (Crypto Locking)** of my blockchain internship at CodeAlpha.  
It allows users to **lock Ether for a specific duration** and **withdraw partially or fully** after the lock period has expired.

---

## 🧭 Features

- ✅ Deposit ETH with a chosen lock duration (in seconds).  
- ✅ Uses `block.timestamp` to enforce time lock.  
- ✅ Supports **partial or full withdrawals** after unlock.  
- ✅ Tracks deposit amount, start time, and unlock time for each user.  
- ✅ Shows real-time lock status, including remaining seconds and balances.  
- ✅ Allows new deposits after full withdrawal.

---

## 🧠 Smart Contract Overview

**File:** `EthTimeLockPartial.sol`  
**Language:** Solidity ^0.8.20

### Functions
| Function | Description |
|----------|-------------|
| `deposit(uint256 amountWei, uint256 lockDuration)` | Lock a specific amount of ETH for `lockDuration` seconds. |
| `withdraw(uint256 amountWei)` | Withdraw part or all of your locked ETH after the lock period expires. |
| `getStatus(address user)` | View your locked amount, start time, unlock time, remaining time, contract balance, and wallet balance. |

---

## 🧪 How to Test (Using Remix)

1. Open [Remix IDE](https://remix.ethereum.org/).
2. Create a new file named `EthTimeLockPartial.sol` and paste the contract code.
3. Compile the contract with Solidity version **0.8.20**.
4. Deploy it to Remix VM (or any testnet).
5. **Deposit ETH**:
   - In “Value” field: `0.1 ether` (example)
   - `amountWei`: `100000000000000000` (same amount in wei)
   - `lockDuration`: `60` (seconds)
   - Click **transact**.
6. **Check status** with `getStatus(yourAddress)`.
7. Wait for the lock to expire (when `secondsLeft` = 0).
8. **Withdraw ETH**:
   - You can withdraw **part** of your funds or the full amount.
9. Re-deposit again after full withdrawal.

---

## 🕒 Example Values

| ETH | Wei |
|-----|----------------------------|
| 0.01 ETH | 10000000000000000 |
| 0.1 ETH | 100000000000000000 |
| 1 ETH | 1000000000000000000 |
| 5 ETH | 5000000000000000000 |

---

## 🧰 Tech Stack

- Solidity ^0.8.20  
- [Remix IDE](https://remix.ethereum.org/)  
- [Git](https://git-scm.com/) for version control

---

## 📌 Task Reference

> **Task 4:** Personal Portfolio (Crypto Locking)  
> - Users can deposit Ether and set a lock time.  
> - Lock enforced with `block.timestamp`.  
> - Early withdrawals are blocked.  
> - Contract stores deposits and unlock times.  
> - Tested on Remix IDE.

---

## 🧑‍💻 Author

**Anubrata**  
Blockchain Development Internship – CodeAlpha

📎 GitHub Repo: [Codealpha_personalportfolio](https://github.com/Anubrata2004/Codealpha_personalportfolio)

---

## ⚠️ Disclaimer
This contract is for **educational purposes**.  
Do not use it in production without a professional audit.
