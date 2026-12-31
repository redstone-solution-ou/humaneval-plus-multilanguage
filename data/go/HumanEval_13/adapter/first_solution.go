package solution

// GreatestCommonDivisor returns the greatest common divisor of the integers
// a and b.
//
// Examples:
//
//	GreatestCommonDivisor(3, 5)   // 1
//	GreatestCommonDivisor(25, 15) // 5
func GreatestCommonDivisor(a, b int) int {
	for b != 0 {
		a, b = b, a%b
	}
	if a < 0 {
		return -a
	}
	return a
}
