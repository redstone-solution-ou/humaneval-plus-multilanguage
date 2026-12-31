package solution

import "slices"

// SortArray returns a sorted copy of nums, a slice of non-negative integers.
//
// The copy is sorted in ascending order if the sum of the first and the last
// elements of nums is odd, and in descending order if that sum is even.
//
// SortArray does not modify nums. If nums is empty, the result is empty.
//
// Examples:
//
//	SortArray([]int{})                    // []int{}
//	SortArray([]int{5})                   // []int{5}
//	SortArray([]int{2, 4, 3, 0, 1, 5})    // []int{0, 1, 2, 3, 4, 5}
//	SortArray([]int{2, 4, 3, 0, 1, 5, 6}) // []int{6, 5, 4, 3, 2, 1, 0}
func SortArray(nums []int) []int {
	if len(nums) == 0 {
		return []int{}
	}
	sorted := slices.Clone(nums)
	slices.Sort(sorted)
	// The sum is even when both values have the same parity. Comparing the
	// low bits avoids an overflow of the sum.
	if nums[0]&1 == nums[len(nums)-1]&1 {
		slices.Reverse(sorted)
	}
	return sorted
}
