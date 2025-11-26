// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title BeggingContract 讨饭合约
 * @dev 允许用户捐赠以太币，合约所有者可以提取资金
 */
contract BeggingContract { 
     // 记录每个捐赠者的捐赠金额
    mapping(address => uint256) public donations;

    // 合约所有者地址
    address public owner;
    
    // 合约总余额
    uint256 public totalBalance;

    event DonationReceived(address indexed donor, uint256 amount);
    event Withdrawal(address indexed owner,uint256 amount);

    /**
     * @dev 构造函数，设置合约所有者
     */
    constructor() {
        owner = msg.sender;
    }

     /**
     * @dev 捐赠函数，允许用户向合约发送以太币
     */
    function donate() public payable {
        require(msg.value > 0, "donate amount must be greater than 0");
        
        // 更新捐赠记录
        donations[msg.sender] += msg.value;
        
        // 更新合约总余额
        totalBalance += msg.value;
        
        // 触发捐赠事件
        emit DonationReceived(msg.sender, msg.value);
    }

    /**
     * @dev 查询指定地址的捐赠金额
     * @param _donor 捐赠者地址
     * @return 指定地址的捐赠金额
     */
    function getDonation(address _donor) public view returns(uint256) {
        return donations[_donor];
    }

    /**
     * @dev 合约所有者提取资金函数
     * @param _amount 提取金额
     */
     function withdraw (uint256 _amount) public onlyOwner {
        require(_amount <= totalBalance, "withdraw amount must be less than total balance");
        require(_amount > 0 , "withdraw amount must be greater than 0");

        // 更新合约金额
        totalBalance -= _amount;

        // 转账给所有者
        payable(owner).transfer(_amount);

        // 触发提款事件
        emit Withdrawal(owner, _amount);
    }

     /**
     * @dev 提取全部资金
     */
    function withdrawAll() public onlyOwner {
        require(totalBalance > 0, "contract balance must be greater than 0");
        
        uint256 amount = totalBalance;
        totalBalance = 0;
        
        // 转账给所有者
        payable(owner).transfer(amount);
        
        // 触发提款事件
        emit Withdrawal(owner, amount);
    }

     /**
     * @dev 修饰符，限制只有合约所有者才能调用
     */
    modifier onlyOwner() {
        require(msg.sender == owner, "only owner can call this function");
        _;
    }

     /**
     * @dev 接收以太币的回调函数
     */
    receive() external payable {
        donate();
    }
}