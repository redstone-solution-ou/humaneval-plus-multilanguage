package solution

// IncrList returns a new slice with the elements of l incremented by 1.
//
// Examples:
//
//	IncrList([]int{1, 2, 3}) // []int{2, 3, 4}
//	IncrList([]int{5, 3, 5, 2, 3, 3, 9, 0, 123}) // []int{6, 4, 6, 3, 4, 4, 10, 1, 124}
func IncrList[T int | float64](l []T) []T {
	result := make([]T, len(l))
	for i, v := range l {
		result[i] = v + 1
	}
	return result
}
