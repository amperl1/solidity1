// SPDX-License-Identifier: MIT
pragma solidity >0.8.0 <0.9.0;


contract BeggingContract {

    address owner;

    mapping(address owner => uint256) private _donates;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner(){
        require(msg.sender == owner,"only owner");
        _;
    }
    receive() external payable{
        donate();
    }

    function donate() internal {
        _donates[msg.sender] += msg.value;
    }

    function getDonation(address people) public view returns(uint){
        return _donates[people];
    }

    function withdraw() external payable onlyOwner {
        payable(owner).transfer(address(this).balance);
    }
}