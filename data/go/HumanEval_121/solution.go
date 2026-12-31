package solution

// Solution returns the sum of all of the odd elements of lst that are in even
// positions (0-based indices 0, 2, 4, ...). The slice lst is non-empty.
//
// Examples:
//
//	Solution([]int{5, 8, 7, 1})        // 12
//	Solution([]int{3, 3, 3, 3, 3})     // 9
//	Solution([]int{30, 13, 24, 321})   // 0
func Solution(lst []int) int {
	sum := 0
	for i := 0; i < len(lst); i += 2 {
		// In Go, the remainder of a negative odd number is -1.
		if lst[i]%2 != 0 {
			sum += lst[i]
		}
	}
	return sum
}
