package solution

// FizzBuzz returns the number of times the digit 7 appears in the
// non-negative integers less than n that are divisible by 11 or 13.
//
// Examples:
//
//	FizzBuzz(50) // 0
//	FizzBuzz(78) // 2
//	FizzBuzz(79) // 3
func FizzBuzz(n int) int {
	count := 0
	for i := range n {
		if i%11 == 0 || i%13 == 0 {
			count += countSevens(i)
		}
	}
	return count
}

// countSevens returns the number of times the digit 7 appears in the
// decimal representation of the non-negative integer x.
func countSevens(x int) int {
	count := 0
	for ; x > 0; x /= 10 {
		if x%10 == 7 {
			count++
		}
	}
	return count
}
