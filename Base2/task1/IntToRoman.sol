// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract IntToRoman {
    /**
     * @dev 将整数转换为罗马数字
     * @param num 要转换的整数 (1 <= num <= 3999)
     * @return roman 罗马数字字符串
     */
    function intToRoman(uint num) public pure returns (string memory roman) {
        // 定义数值和对应罗马数字的映射关系，按从大到小排列
        uint[] memory values = new uint[](13);
        values[0] = 1000;
        values[1] = 900;
        values[2] = 500;
        values[3] = 400;
        values[4] = 100;
        values[5] = 90;
        values[6] = 50;
        values[7] = 40;
        values[8] = 10;
        values[9] = 9;
        values[10] = 5;
        values[11] = 4;
        values[12] = 1;
        
        string[] memory symbols = new string[](13);
        symbols[0] = "M";
        symbols[1] = "CM";
        symbols[2] = "D";
        symbols[3] = "CD";
        symbols[4] = "C";
        symbols[5] = "XC";
        symbols[6] = "L";
        symbols[7] = "XL";
        symbols[8] = "X";
        symbols[9] = "IX";
        symbols[10] = "V";
        symbols[11] = "IV";
        symbols[12] = "I";
        
        // 构建结果字符串
        bytes memory result = new bytes(0);
        
        // 从最大的数值开始匹配
        for (uint i = 0; i < values.length && num > 0; i++) {
            // 计算当前数值能匹配多少次
            uint count = num / values[i];
            
            // 如果能匹配，则添加对应数量的罗马数字符号
            if (count > 0) {
                for (uint j = 0; j < count; j++) {
                    result = abi.encodePacked(result, bytes(symbols[i]));
                }
                
                // 更新剩余数值
                num = num % values[i];
            }
        }
        
        return string(result);
    }
}