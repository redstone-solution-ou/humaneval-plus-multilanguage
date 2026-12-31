package solution

import (
	"cmp"
	"math/bits"
	"slices"
)

// SortArray returns a new slice with the integers of arr sorted in ascending
// order of the number of ones in their binary representation. Integers with
// the same number of ones are sorted by their decimal value, in ascending
// order.
//
// For a negative integer, count the ones in the binary representation of its
// absolute value: -5 has two ones, like 5.
//
// Examples:
//
//	SortArray([]int{1, 5, 2, 3, 4})      // []int{1, 2, 4, 3, 5}
//	SortArray([]int{-2, -3, -4, -5, -6}) // []int{-4, -2, -6, -5, -3}
//	SortArray([]int{1, 0, 2, 3, 4})      // []int{0, 1, 2, 4, 3}
func SortArray(arr []int) []int {
	sorted := slices.Clone(arr)
	slices.SortFunc(sorted, func(a, b int) int {
		return cmp.Or(
			cmp.Compare(onesCount(a), onesCount(b)),
			cmp.Compare(a, b),
		)
	})
	return sorted
}

// onesCount returns the number of ones in the binary representation of the
// absolute value of n.
func onesCount(n int) int {
	if n < 0 {
		n = -n
	}
	return bits.OnesCount(uint(n))
}
