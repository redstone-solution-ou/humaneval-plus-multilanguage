package solution

import "math"

// PairsSumToZero reports whether two distinct elements of nums, that is,
// elements at two different positions, sum to zero.
//
// Examples:
//
//	PairsSumToZero([]int{1, 3, 5, 0})         // false
//	PairsSumToZero([]int{1, 3, -2, 1})        // false
//	PairsSumToZero([]int{1, 2, 3, 7})         // false
//	PairsSumToZero([]int{2, 4, -5, 3, 5, 7})  // true
//	PairsSumToZero([]int{1})                  // false
func PairsSumToZero(nums []int) bool {
	seen := make(map[int]struct{}, len(nums))
	for _, n := range nums {
		if n == math.MinInt {
			// The negation of math.MinInt is not an int, so it has no pair.
			continue
		}
		if _, ok := seen[-n]; ok {
			return true
		}
		seen[n] = struct{}{}
	}
	return false
}
