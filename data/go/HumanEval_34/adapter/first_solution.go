package solution

import (
	"cmp"
	"slices"
)

// Unique returns the distinct elements of l, sorted in ascending order.
// It does not modify l.
//
// Example:
//
//	Unique([]int{5, 3, 5, 2, 3, 3, 9, 0, 123}) // []int{0, 2, 3, 5, 9, 123}
func Unique[T cmp.Ordered](l []T) []T {
	sorted := slices.Clone(l)
	slices.Sort(sorted)
	return slices.Compact(sorted)
}
