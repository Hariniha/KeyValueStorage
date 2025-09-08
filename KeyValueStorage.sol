// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

//keyValueStorage func
contract KeyValueStorage {
    // Owner of the contract (optional for restricted updates)
    address public owner;

    // Mapping to store key-value pairs
    mapping(string => string) private data;

    // Event triggered when a key is updated
    event ValueUpdated(string key, string value);

    constructor() {
        owner = msg.sender;
    }

    /// Set value for a given key
   
    function setValue(string calldata key, string calldata value) public {
        data[key] = value;
        emit ValueUpdated(key, value);
    }

    //Get value for a given key
    
    function getValue(string calldata key) public view returns (string memory value) {
        return data[key];
    }

    ///  Delete a key-value pair
    
    function deleteValue(string calldata key) public {
        delete data[key];
        emit ValueUpdated(key, "");
    }
}
