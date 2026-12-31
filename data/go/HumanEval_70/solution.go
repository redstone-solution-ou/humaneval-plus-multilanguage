package solution

import "slices"

// StrangeSortList returns the integers of lst in strange order.
//
// Strange sorting starts with the minimum value, then takes the maximum of
// the remaining integers, then the minimum of the rest, and so on.
//
// Examples:
//
//	StrangeSortList([]int{1, 2, 3, 4}) // returns []int{1, 4, 2, 3}
//	StrangeSortList([]int{5, 5, 5, 5}) // returns []int{5, 5, 5, 5}
//	StrangeSortList([]int{})           // returns []int{}
func StrangeSortList(lst []int) []int {
	sorted := slices.Clone(lst)
	slices.Sort(sorted)

	result := make([]int, 0, len(sorted))
	lo, hi := 0, len(sorted)-1
	for lo <= hi {
		result = append(result, sorted[lo])
		lo++
		if lo <= hi {
			result = append(result, sorted[hi])
			hi--
		}
	}
	return result
}
