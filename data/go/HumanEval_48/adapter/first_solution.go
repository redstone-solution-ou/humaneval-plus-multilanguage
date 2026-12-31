package solution

// IsPalindrome reports whether text is a palindrome, that is, whether its
// characters (runes) read the same forwards and backwards.
//
// Examples:
//
//	IsPalindrome("")      // true
//	IsPalindrome("aba")   // true
//	IsPalindrome("aaaaa") // true
//	IsPalindrome("zbcd")  // false
func IsPalindrome(text string) bool {
	runes := []rune(text)
	for i, j := 0, len(runes)-1; i < j; i, j = i+1, j-1 {
		if runes[i] != runes[j] {
			return false
		}
	}
	return true
}
