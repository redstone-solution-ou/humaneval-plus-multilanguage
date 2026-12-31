package solution

// PrimeLength reports whether the length of s, counted in characters (runes),
// is a prime number.
//
// Examples:
//
//	PrimeLength("Hello") == true
//	PrimeLength("abcdcba") == true
//	PrimeLength("kittens") == true
//	PrimeLength("orange") == false
func PrimeLength(s string) bool {
	n := len([]rune(s))
	if n < 2 {
		return false
	}
	for d := 2; d*d <= n; d++ {
		if n%d == 0 {
			return false
		}
	}
	return true
}
