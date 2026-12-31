package solution

// AddElements returns the sum of the elements with at most two digits among
// the first k elements of the non-empty slice arr. The sign of a negative
// number does not count as a digit.
//
// Example:
//
//	AddElements([]int{111, 21, 3, 4000, 5, 6, 7, 8, 9}, 4) // returns 24, the sum of 21 + 3
//
// Constraints:
//  1. 1 <= len(arr) <= 100
//  2. 1 <= k <= len(arr)
func AddElements(arr []int, k int) int {
	sum := 0
	for _, v := range arr[:min(k, len(arr))] {
		if v >= -99 && v <= 99 {
			sum += v
		}
	}
	return sum
}
