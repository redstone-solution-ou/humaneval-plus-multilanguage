package solution

// RollingMax returns a slice of the same length as numbers in which the
// element at index i is the maximum of numbers[0] through numbers[i].
// For an empty input, the result is empty.
//
// Example:
//
//	RollingMax([]int{1, 2, 3, 2, 3, 4, 2}) // returns []int{1, 2, 3, 3, 3, 4, 4}
func RollingMax(numbers []int) []int {
	result := make([]int, len(numbers))
	for i, n := range numbers {
		if i > 0 {
			n = max(n, result[i-1])
		}
		result[i] = n
	}
	return result
}
