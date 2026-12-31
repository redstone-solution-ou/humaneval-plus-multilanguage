package solution

import "slices"

// SortEven takes a slice l and returns a slice of the same length that is
// identical to l at the odd indices, while its values at the even indices are
// the values of l at the even indices, but sorted in ascending order.
//
// Examples:
//
//	SortEven([]int{1, 2, 3})    // []int{1, 2, 3}
//	SortEven([]int{5, 6, 3, 4}) // []int{3, 6, 5, 4}
func SortEven(l []int) []int {
	evens := make([]int, 0, (len(l)+1)/2)
	for i := 0; i < len(l); i += 2 {
		evens = append(evens, l[i])
	}
	slices.Sort(evens)

	result := slices.Clone(l)
	for i, v := range evens {
		result[2*i] = v
	}
	return result
}
