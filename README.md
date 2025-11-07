Thank-You Token (Reputation Points on Stacks)

A Clarity smart contract that enables users to send non-transferable **"thank you"** reputation tokens to other wallets on the Stacks blockchain.  
These tokens **cannot be transferred or traded** — they can **only be earned** when another user decides to appreciate your contribution.

This contract is designed to promote **positivity, collaboration, and recognition** in decentralized communities.

Features

| Feature  Description 
| Give reputation | Users can send thank-you tokens to another wallet |
| No self-awards | A user cannot thank themselves |
| Non-transferable | Reputation cannot be moved once earned |
| Track balances | View how much reputation any user has |
| Global stats | View total reputation created on the contract |

Smart Contract Overview

- Users call `give-thanks(recipient, amount)` to award reputation.
- The contract records how much reputation each wallet has earned.
- The contract maintains a **global total** of all reputation awarded.

Reputation = earned through positive interactions 
Not purchased or farmed 

Functions

Public Functions
| Function | Purpose |
|---------|---------|
| `give-thanks (recipient principal) (amount uint)` | Awards reputation to another user |

Read-Only Functions
| Function | Purpose |
|---------|---------|
| `get-thanks-of (user principal)` | Returns how much reputation a user has |
| `get-total-thanks` | Returns global total reputation awarded |
| `get-owner` | Returns the contract deployer |

Run & Test Using Clarinet

```bash
clarinet check
clarinet test
