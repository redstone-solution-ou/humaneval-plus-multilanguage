package solution

// SpecialFilter returns the number of elements of nums that are greater than 10
// and whose first and last digits are both odd (1, 3, 5, 7, 9).
//
// For example:
//
//	SpecialFilter([]int{15, -73, 14, -15}) // => 1
//	SpecialFilter([]int{33, -2, -3, 45, 21, 109}) // => 2
func SpecialFilter(nums []int) int {
	count := 0
	for _, n := range nums {
		if n <= 10 || n%2 == 0 {
			continue
		}
		first := n
		for first >= 10 {
			first /= 10
		}
		if first%2 == 1 {
			count++
		}
	}
	return count
}
