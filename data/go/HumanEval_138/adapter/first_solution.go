package solution

// IsEqualToSumEven reports whether n can be written as the sum of exactly
// 4 positive even numbers.
//
// Examples:
//
//	IsEqualToSumEven(4) == false
//	IsEqualToSumEven(6) == false
//	IsEqualToSumEven(8) == true
func IsEqualToSumEven(n int) bool {
	// The smallest such sum is 2+2+2+2 = 8, and any larger even number is
	// reached by increasing one of the terms.
	return n >= 8 && n%2 == 0
}
