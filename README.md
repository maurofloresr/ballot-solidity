# Ballot - Voting System in Solidity

My first Solidity smart contract, built as a practice exercise while preparing for the Monad Blitz Buenos Aires hackathon.

## The Problem I Found
In Solidity, mappings return 0 by default when a key doesn't exist.
If you use an array starting at index 0, you can't distinguish between 
"never voted" and "voted for proposal 0".

## The Solution
Use a separate Voter struct with a dedicated bool voted field,
instead of relying on the array index as an indicator.

## Functions
- `createProposal` — create a new proposal
- `vote` — vote for a proposal (one vote per wallet)
- `getVotes` — check how many votes a proposal has
- `hasVoted` — check if a wallet has already voted
- `closeProposal` — close a proposal (only the creator can do this)

## Stack
- Solidity ^0.8.28
- Remix IDE

## Deployed Contract
Network: Monad Testnet  
Address: 0xe9d07ABc69a5Bd7fa97EA574385551F06D9F73F2  
Explorer: https://testnet.monadexplorer.com/address/0xe9d07ABc69a5Bd7fa97EA574385551F06D9F73F2
