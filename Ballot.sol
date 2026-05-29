// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract Ballot {

    struct Proposal {
        address wallet;
        string name;
        string proposal;
        uint votes;
        bool open;
    }

    struct Voter {
        bool voted;
        uint vote;
    }

    Proposal[] public proposals;
    mapping(address => Voter) public voters;

    modifier checkValidProposal(uint _proposalId) {
        require(_proposalId < proposals.length, "Invalid proposal");
        _;
    }

    function createProposal(string memory _name, string memory _proposal) public {
        proposals.push(Proposal(msg.sender, _name, _proposal, 0, true));
    }

    function vote(uint _proposalId) public checkValidProposal(_proposalId) {
        require(!voters[msg.sender].voted, "You have already voted");
        require(proposals[_proposalId].open, "This proposal is closed");
        voters[msg.sender].voted = true;
        voters[msg.sender].vote = _proposalId;
        proposals[_proposalId].votes++;
    }

    function getVotes(uint _proposalId) public view checkValidProposal(_proposalId) returns(uint) {
        return proposals[_proposalId].votes;
    }

    function hasVoted(address _wallet) public view returns(bool) {
        return voters[_wallet].voted;
    }

    function closeProposal(uint _proposalId) public checkValidProposal(_proposalId) {
        require(msg.sender == proposals[_proposalId].wallet, "Only creator can close");
        proposals[_proposalId].open = false;
    }
}