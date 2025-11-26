// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ERC20 {

    constructor(
        string memory name_,
        string memory symbol_,
        uint256 initialSupply_
    ) {
        _name = name_;
        _symbol = symbol_;
        _decimals = 18;
        _totalSupply = initialSupply_ * 10 ** 18;
        _balances[msg.sender] = _totalSupply;
        _owner = msg.sender;  // 设置部署者为所有者
    }

    modifier onlyOwner() {
    require(msg.sender == _owner, "Ownable: caller is not the owner");
    _;
}
    // 1. 存储每个地址的余额
    mapping(address => uint256) private _balances;

    // 2. 存储授权信息（谁授权给谁多少额度）
    mapping(address => mapping(address => uint256)) private _allowances;

    // 3. 合约所有者
    address private _owner;

    // 4. 还需要一些其他必要的状态变量
    uint256 private _totalSupply; // 总供应量
    string private _name; // 代币名称
    string private _symbol; // 代币符号
    uint8 private _decimals; // 小数位数

    // 转账事件：当发生转账时触发
    event Transfer(address indexed from, address indexed to, uint256 value);

    // 授权事件：当发生授权时触发
    event Approval(
        address indexed owner,
        address indexed spender,
        uint256 value
    );

    // 返回代币名称
    function name() public view returns (string memory) {
        return _name;
    }

    // 返回代币符号
    function symbol() public view returns (string memory) {
        return _symbol;
    }

    // 返回小数位数（通常为18）
    function decimals() public view returns (uint8) {
        return _decimals;
    }

    // 返回总供应量
    function totalSupply() public view returns (uint256) {
        return _totalSupply;
    }

    // 返回指定地址的余额
    function balanceOf(address account) public view returns (uint256) {
        return _balances[account];
    }

    function transfer(address to, uint256 amount) public returns (bool) {
        require(to != address(0), "ERC20: transfer to the zero address");
        require(
            _balances[msg.sender] >= amount,
            "ERC20: transfer amount exceeds balance"
        );
        _balances[msg.sender] -= amount;
        _balances[to] += amount;
        emit Transfer(msg.sender, to, amount);
        return true;
    }

    function approve(address spender, uint256 value) public returns (bool) {
        require(spender != address(0), "ERC20: approve to the zero address");

        // 更新授权映射
        _allowances[msg.sender][spender] = value;

        emit Approval(msg.sender, spender, value);

        return true;
    }

    function allowance(
        address owner,
        address spender
    ) public view returns (uint256) {
        return _allowances[owner][spender];
    }

    function transferFrom(
        address from,
        address to,
        uint256 amount
    ) public returns (bool) {
        require(from != address(0), "ERC20: transfer from the zero address");
        require(to != address(0), "ERC20: transfer to the zero address");

        require(
            _balances[from] >= amount,
            "ERC20: transfer amount exceeds balance"
        );
        // 检查授权额度
        require(
            _allowances[from][msg.sender] >= amount,
            "ERC20: insufficient allowance"
        );

        // 更新余额
        _balances[from] -= amount;
        _balances[to] += amount;

        // 更新授权额度
        _allowances[from][msg.sender] -= amount;

        emit Transfer(from, to, amount);
        return true;
    }

    function mint (address to, uint256 amount) public onlyOwner returns (bool){
        require(to != address(0), "ERC20: mint to the zero address");
        _totalSupply += amount;
        _balances[to] += amount;
        emit Transfer(address(0), to, amount);
        return true;
    }
}
