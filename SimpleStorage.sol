// SPDX-License-Identifier:MIT
pragma solidity 0.8.24;

contract SimpleStorage {
    uint256 public favnumber;
    struct Person{
        string name;
        uint256 number;
    } 
    mapping(string=>uint256)  nametonumber;
    Person[] public listofpeople;
    function addPerson( string   memory _name,uint256 _number) public {
        Person memory person= Person({
            name:_name,
            number:_number
        });
        listofpeople.push(person);
        nametonumber[_name]=_number;
    }
    function retrievenumber() public view returns(uint256){
        return favnumber;
    }
    function updatenumber(uint256 _number) public{
        favnumber=_number;
    }
    function retriver_numberofperson(string memory  _name) public view returns(uint256){
        return nametonumber[_name];
    }

}
 