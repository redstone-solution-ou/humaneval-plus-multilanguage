package solution

import "slices"

// SortThird returns a new slice that is identical to l at the indices that are
// not divisible by three, while its values at the indices that are divisible by
// three are the values of l at those indices, sorted in ascending order.
// It does not modify l.
//
// Examples:
//
//	SortThird([]int{1, 2, 3})             // []int{1, 2, 3}
//	SortThird([]int{5, 6, 3, 4, 8, 9, 2}) // []int{2, 6, 3, 4, 8, 9, 5}
func SortThird(l []int) []int {
	thirds := make([]int, 0, (len(l)+2)/3)
	for i := 0; i < len(l); i += 3 {
		thirds = append(thirds, l[i])
	}
	slices.Sort(thirds)

	result := slices.Clone(l)
	for i, v := range thirds {
		result[3*i] = v
	}
	return result
}
