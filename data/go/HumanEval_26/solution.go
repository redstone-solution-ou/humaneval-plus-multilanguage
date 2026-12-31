package solution

// RemoveDuplicates returns the elements of numbers that occur exactly once.
// Every element that occurs more than once is removed entirely, including its
// first occurrence. The remaining elements keep the same order as in the input.
//
// For example:
//
//	RemoveDuplicates([]int{1, 2, 3, 2, 4}) // returns []int{1, 3, 4}
func RemoveDuplicates(numbers []int) []int {
	counts := make(map[int]int, len(numbers))
	for _, n := range numbers {
		counts[n]++
	}
	result := make([]int, 0, len(numbers))
	for _, n := range numbers {
		if counts[n] == 1 {
			result = append(result, n)
		}
	}
	return result
}
