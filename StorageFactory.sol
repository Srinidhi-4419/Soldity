// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract SimpleStorage {
    uint256 public favNumber;

    struct Person {
        string name;
        uint256 favoriteNumber;
    }

    mapping(string => uint256) public nameToNumber;
    Person[] public listOfPeople;

    function addPerson(string memory _name, uint256 _number) public {
        listOfPeople.push(Person(_name, _number));
        nameToNumber[_name] = _number;
    }

    function retrieveNumber() public view returns (uint256) {
        return favNumber;
    }

    function updateNumber(uint256 _number) public {
        favNumber = _number;
    }

    function retrieveNumberOfPerson(string memory _name) public view returns (uint256) {
        return nameToNumber[_name];
    }
}
