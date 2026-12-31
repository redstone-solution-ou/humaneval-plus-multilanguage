package solution

import "strconv"

// Solve returns the sum of the decimal digits of n, written in binary.
//
// The result has no prefix and no leading zeros; it is "0" when n is 0.
//
// Constraints: 0 <= n <= 10000.
//
// Examples:
//
//	Solve(1000) // the sum of the digits is 1, returns "1"
//	Solve(150)  // the sum of the digits is 6, returns "110"
//	Solve(147)  // the sum of the digits is 12, returns "1100"
func Solve(n int) string {
	sum := 0
	for ; n > 0; n /= 10 {
		sum += n % 10
	}
	return strconv.FormatInt(int64(sum), 2)
}
