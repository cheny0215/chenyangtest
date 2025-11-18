// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MergeSortedArray {
    /**
     * @dev 合并两个有序数组
     * @param _nums1 数组1
     * @param _nums2 数组2
     */

    function merge(
        uint256[] memory _nums1,
        uint256[] memory _nums2
    ) public pure returns (uint256[] memory) {
        uint256[] memory result = new uint256[](_nums1.length + _nums2.length);
        for (uint256 i = 0; i < _nums1.length; i++) {
            result[i] = _nums1[i];
        }
        for (uint256 i = 0; i < _nums2.length; i++) {
            result[_nums1.length + i] = _nums2[i];
        }

        for (uint256 i = 0; i < result.length - 1; i++){
            uint minindex = i;
            for (uint256 j = i + 1; j < result.length; j++){
                if (result[j] < result[minindex]){
                    minindex = j;
                }
            }
            if(minindex != i){
                (result[i], result[minindex]) = (result[minindex], result[i]);
            }
        }
        return result;
    }
}
