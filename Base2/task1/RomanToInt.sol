// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RomanToInt {
    /* *
     * @dev 将罗马数字转换为整数
     * @param _roman 罗马数字
     * @return 整数
     */
    function romanToInt(string memory _roman) public pure returns (uint256) {
        bytes memory romanBytes = bytes(_roman);
        uint256 result = 0;
        uint256 leng = romanBytes.length;
        for (uint256 i = 0; i < leng; ) {
            uint256 currentValue = getRomanValue(romanBytes[i]);
            if (i + 1 < leng) {
                uint256 nextValue = getRomanValue(romanBytes[i + 1]);
                if (currentValue < nextValue) {
                    result += nextValue - currentValue;
                    i += 2;
                } else {
                    result += currentValue;
                    i += 1;
                }
            } else {
                result += currentValue;
                i += 1;
            }
        }
        return result;
    }
    function getRomanValue(bytes1 romanChar) private pure returns (uint256) {
        if (romanChar == "I") return 1;
        if (romanChar == "V") return 5;
        if (romanChar == "X") return 10;
        if (romanChar == "L") return 50;
        if (romanChar == "C") return 100;
        if (romanChar == "D") return 500;
        if (romanChar == "M") return 1000;
        revert("Invalid Roman numeral");
    }
}
