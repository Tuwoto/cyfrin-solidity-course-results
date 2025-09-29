# Solidity Course 


This README documents what I built and learned while completing Cyfrin Updraft’s **Solidity fundamentals** course (Remix-based). 

---

## Quick overview
- **Course goal:** Learn Solidity fundamentals using Remix examples — storage, memory vs calldata, arrays, structs, mappings, inheritance, payable functions, and oracle interaction.  
- **Main example contracts:** `SimpleStorage`, `StorageFactory`, `AddStorage` with inheritance examples, and `FundMe` (crowdsourcing).

## Course link
- Solidity fundamentals — Cyfrin Updraft: https://updraft.cyfrin.io/courses/solidity

## What I built (files)
- `contracts/SimpleStorage.sol` — demonstrates basic types, setter/getter, memory vs calldata, arrays and structs.  
- `contracts/StorageFactory.sol` — factory/manager contract that deploys and interacts with `SimpleStorage` instances.  
- `contracts/AddStorage.sol` — small parent/child example showing `is` and `override` usage.  
- `contracts/FundMe.sol` — crowdfunding example: accept funds, enforce minimum (USD-based using an oracle), owner withdraw, and payable functions.

## What i learned
- Understand how storage works and where gas costs come from.  
- Learn common Solidity patterns (factories, inheritance, owner-only functions).  
- Practice integrating external data (oracle interfaces like Chainlink) and writing payable logic safely.
- Use **Remix** while doing so.

## Deployment 
- FundMe deployed on Sepolia: `0x12fB445AC4DE09b62dda91E82daD232ED901705C` 
- Etherscan link: https://sepolia.etherscan.io/address/0x12fb445ac4de09b62dda91e82dad232ed901705c 

---