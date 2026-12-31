package solution

import "slices"

// Common returns the sorted unique elements that appear in both l1 and l2.
//
// Examples:
//
//	Common([]int{1, 4, 3, 34, 653, 2, 5}, []int{5, 7, 1, 5, 9, 653, 121}) // []int{1, 5, 653}
//	Common([]int{5, 3, 2, 8}, []int{3, 2})                                // []int{2, 3}
func Common(l1, l2 []int) []int {
	inL2 := make(map[int]bool, len(l2))
	for _, v := range l2 {
		inL2[v] = true
	}

	result := []int{}
	for _, v := range l1 {
		if inL2[v] {
			result = append(result, v)
		}
	}

	slices.Sort(result)
	return slices.Compact(result)
}
