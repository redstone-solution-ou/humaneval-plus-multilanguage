package solution

// GenerateIntegers returns the even digits between the positive integers a and
// b, inclusive, in ascending order. The bounds may be given in either order.
//
// For example:
//
//	GenerateIntegers(2, 8)   // []int{2, 4, 6, 8}
//	GenerateIntegers(8, 2)   // []int{2, 4, 6, 8}
//	GenerateIntegers(10, 14) // []int{}
func GenerateIntegers(a, b int) []int {
	lo, hi := min(a, b), max(a, b)
	digits := []int{}
	for d := 2; d <= 8; d += 2 {
		if lo <= d && d <= hi {
			digits = append(digits, d)
		}
	}
	return digits
}
