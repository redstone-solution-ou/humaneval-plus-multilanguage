package solution

// Multiply returns the product of the unit digits of a and b.
// The sign of a number does not affect its unit digit: the unit digit
// of -15 is 5.
//
// The input is always valid.
//
// Examples:
//
//	Multiply(148, 412)   // returns 16
//	Multiply(19, 28)     // returns 72
//	Multiply(2020, 1851) // returns 0
//	Multiply(14, -15)    // returns 20
func Multiply(a, b int) int {
	return unitDigit(a) * unitDigit(b)
}

// unitDigit returns the last decimal digit of n, ignoring its sign.
func unitDigit(n int) int {
	d := n % 10
	if d < 0 {
		return -d
	}
	return d
}
