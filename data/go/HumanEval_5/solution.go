package solution

// Intersperse returns a new slice with delimiter inserted between every two
// consecutive elements of numbers. The input slice is not modified. If numbers
// is empty, the result is empty.
//
// Examples:
//
//	Intersperse([]int{}, 4)        // []int{}
//	Intersperse([]int{1, 2, 3}, 4) // []int{1, 4, 2, 4, 3}
func Intersperse(numbers []int, delimiter int) []int {
	if len(numbers) == 0 {
		return []int{}
	}
	result := make([]int, 0, 2*len(numbers)-1)
	for i, n := range numbers {
		if i > 0 {
			result = append(result, delimiter)
		}
		result = append(result, n)
	}
	return result
}
