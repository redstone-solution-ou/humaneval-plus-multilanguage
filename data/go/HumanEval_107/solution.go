package solution

// EvenOddPalindrome returns the number of even and odd integer palindromes
// that fall within the range [1, n], inclusive.
//
// Example 1:
//
//	EvenOddPalindrome(3) // returns 1, 2
//
// The integer palindromes are 1, 2, 3. One of them is even, and two of them
// are odd.
//
// Example 2:
//
//	EvenOddPalindrome(12) // returns 4, 6
//
// The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them are
// even, and six of them are odd.
//
// Notes:
//  1. 1 <= n <= 10^3
//  2. The results are the number of even and odd integer palindromes,
//     respectively.
func EvenOddPalindrome(n int) (even, odd int) {
	for i := 1; i <= n; i++ {
		if !isPalindrome(i) {
			continue
		}
		if i%2 == 0 {
			even++
		} else {
			odd++
		}
	}
	return even, odd
}

// isPalindrome reports whether the decimal digits of the positive integer x
// read the same in both directions.
func isPalindrome(x int) bool {
	reversed := 0
	for rest := x; rest > 0; rest /= 10 {
		reversed = reversed*10 + rest%10
	}
	return reversed == x
}
