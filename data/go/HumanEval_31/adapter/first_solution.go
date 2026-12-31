package solution

// IsPrime reports whether n is a prime number.
//
// Examples:
//
//	IsPrime(6)     // false
//	IsPrime(101)   // true
//	IsPrime(11)    // true
//	IsPrime(13441) // true
//	IsPrime(61)    // true
//	IsPrime(4)     // false
//	IsPrime(1)     // false
func IsPrime(n int) bool {
	if n < 2 {
		return false
	}
	if n%2 == 0 {
		return n == 2
	}
	for d := 3; d <= n/d; d += 2 {
		if n%d == 0 {
			return false
		}
	}
	return true
}
