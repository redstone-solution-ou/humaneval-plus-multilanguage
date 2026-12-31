package solution

import "slices"

// Maximum returns the k largest numbers of arr, sorted in ascending order.
// The result has length k, and repeated values in arr are counted separately.
// Maximum does not modify arr.
//
// Example 1:
//
//	Maximum([]int{-3, -4, 5}, 3) // returns []int{-4, -3, 5}
//
// Example 2:
//
//	Maximum([]int{4, -4, 4}, 2) // returns []int{4, 4}
//
// Example 3:
//
//	Maximum([]int{-3, 2, 1, 2, -1, -2, 1}, 1) // returns []int{2}
//
// Notes:
//  1. The length of arr is in the range [1, 1000].
//  2. The elements of arr are in the range [-1000, 1000].
//  3. 0 <= k <= len(arr)
func Maximum(arr []int, k int) []int {
	sorted := slices.Clone(arr)
	slices.Sort(sorted)
	return sorted[len(sorted)-k:]
}
