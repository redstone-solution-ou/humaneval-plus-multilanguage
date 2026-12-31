package solution

import (
	"cmp"
	"slices"
)

// OrderByPoints returns the given integers sorted in ascending order
// according to the sum of their digits.
//
// Note: if there are several items with similar sum of their digits,
// they are ordered by their index in the original slice.
//
// For example:
//
//	OrderByPoints([]int{1, 11, -1, -11, -12}) // returns []int{-1, -11, 1, -12, 11}
//	OrderByPoints([]int{})                    // returns []int{}
func OrderByPoints(nums []int) []int {
	sorted := make([]int, len(nums))
	copy(sorted, nums)
	slices.SortStableFunc(sorted, func(a, b int) int {
		return cmp.Compare(digitSum(a), digitSum(b))
	})
	return sorted
}

// digitSum returns the sum of the decimal digits of n. The leading digit
// of a negative number counts as negative: digitSum(-12) is -1 + 2 = 1.
func digitSum(n int) int {
	sum := 0
	for n >= 10 || n <= -10 {
		d := n % 10
		if d < 0 {
			d = -d
		}
		sum += d
		n /= 10
	}
	return sum + n
}
