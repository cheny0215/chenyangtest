// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BinarySearch {
    /**
     * @dev 二分查找
     * @param _arr 数组
     * @param _target 目标值
     * @return 索引
     */
    function binarySearch(uint256[] memory _arr, uint256 _target) public pure returns (bool,uint256) {
       uint left = 0;
        uint right = _arr.length;
        while(left<right){
            uint mid = (left+right)/2;
            if(_arr[mid] == _target){
                return (true,mid);
            }else if(_arr[mid] < _target){
                left = mid + 1;
            }else{
                right = mid;
            }
        }
        return (false,left);
    }
}