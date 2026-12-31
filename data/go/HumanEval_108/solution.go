package solution

// CountNums returns the number of elements of arr whose sum of digits is
// greater than 0.
//
// If a number is negative, then its first signed digit is negative:
// for example, -123 has the signed digits -1, 2, and 3.
//
// Examples:
//
//	CountNums([]int{}) == 0
//	CountNums([]int{-1, 11, -11}) == 1
//	CountNums([]int{1, 1, 2}) == 3
func CountNums(arr []int) int {
	count := 0
	for _, n := range arr {
		if signedDigitSum(n) > 0 {
			count++
		}
	}
	return count
}

// signedDigitSum returns the sum of the digits of n, where the first digit
// carries the sign of n. It never negates n itself, so it is also correct for
// the smallest int.
func signedDigitSum(n int) int {
	sum := 0
	for n/10 != 0 {
		d := n % 10
		if d < 0 {
			d = -d
		}
		sum += d
		n /= 10
	}
	// n is now the first digit, with its sign.
	return sum + n
}
