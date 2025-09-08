// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

/// @title Key-Value Storage Utility for Developers
/// @notice Simple contract that allows storing and retrieving string key-value pairs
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

    /// @notice Set value for a given key
    /// @param key The key to store
    /// @param value The value to store
    function setValue(string calldata key, string calldata value) public {
        data[key] = value;
        emit ValueUpdated(key, value);
    }

    /// @notice Get value for a given key
    /// @param key The key to retrieve
    /// @return value The value stored
    function getValue(string calldata key) public view returns (string memory value) {
        return data[key];
    }

    /// @notice Delete a key-value pair
    /// @param key The key to delete
    function deleteValue(string calldata key) public {
        delete data[key];
        emit ValueUpdated(key, "");
    }
}
