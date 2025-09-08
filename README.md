# KeyValueStorage Smart Contract

## What it is
A simple on-chain key-value storage smart contract.  
Developers can use it to store, retrieve, and delete string key-value pairs.  

## Functions
- `setValue(string key, string value)` – Store a value for a key.
- `getValue(string key)` – Retrieve the value for a key.
- `deleteValue(string key)` – Delete a key-value pair.
- `ValueUpdated` event – Triggered on updates.

## How to Use
1. Deploy `KeyValueStorage.sol` on Remix IDE (or any Ethereum-compatible testnet).  
2. Call functions via Remix or integrate with Ethers.js/Web3.js.

### Example Ethers.js
```javascript
const contract = new ethers.Contract(address, abi, signer);
await contract.setValue("greeting", "Hello World");
const value = await contract.getValue("greeting");
console.log(value); // "Hello World"
