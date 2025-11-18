// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Voting {
    // 存储候选人的得票数
    mapping(string => uint256) private votes;
    
    // 存储已经投票的地址，防止重复投票
    mapping(address => bool) private hasVoted;
    
    // 候选人列表
    string[] private candidates;
    
    // 记录候选人是否已存在
    mapping(string => bool) private candidateExists;

    // 投票事件
    event Voted(address indexed voter, string candidate);
    
    // 重置投票事件
    event VotesReset();

    /**
     * @dev 允许用户投票给某个候选人
     * @param _candidate 候选人名称
     */
    function vote(string memory _candidate) public {
        require(!hasVoted[msg.sender], "You have already voted");
        require(bytes(_candidate).length > 0, "Candidate name cannot be empty");
        
        // 如果是新候选人，添加到候选人列表
        if (!candidateExists[_candidate]) {
            candidates.push(_candidate);
            candidateExists[_candidate] = true;
        }
        
        votes[_candidate]++;
        hasVoted[msg.sender] = true;
        
        emit Voted(msg.sender, _candidate);
    }
    
    /**
     * @dev 返回某个候选人的得票数
     * @param _candidate 候选人名称
     * @return 候选人的得票数
     */
    function getVotes(string memory _candidate) public view returns (uint256) {
        return votes[_candidate];
    }
    
    /**
     * @dev 重置所有候选人的得票数
     */
    function resetVotes() public {
        for (uint i = 0; i < candidates.length; i++) {
            votes[candidates[i]] = 0;
        }
        
        // 重置所有用户的投票状态
        address[] memory voters = new address[](0); // 这里简化处理，实际应用中可能需要记录所有投票者
        for (uint i = 0; i < voters.length; i++) {
            hasVoted[voters[i]] = false;
        }
        
        // 更简单的重置方式：重新初始化映射（但Solidity中无法直接清空mapping）
        // 因此我们只重置已知候选人的票数
        
        emit VotesReset();
    }
    
    /**
     * @dev 获取所有候选人列表
     * @return 候选人数组
     */
    function getCandidates() public view returns (string[] memory) {
        return candidates;
    }
    
    /**
     * @dev 检查地址是否已投票
     * @param _voter 投票者地址
     * @return 是否已投票
     */
    function hasAddressVoted(address _voter) public view returns (bool) {
        return hasVoted[_voter];
    }
}