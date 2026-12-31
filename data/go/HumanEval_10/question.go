package solution

// isPalindrome reports whether s reads the same forwards and backwards,
// comparing it rune by rune.
func isPalindrome(s string) bool {
	runes := []rune(s)
	for i, j := 0, len(runes)-1; i < j; i, j = i+1, j-1 {
		if runes[i] != runes[j] {
			return false
		}
	}
	return true
}

// MakePalindrome returns the shortest palindrome that begins with s.
// Characters are Unicode code points (runes), not bytes.
//
// The idea of the algorithm is simple:
//   - Find the longest suffix of s that is a palindrome.
//   - Append to the end of s the reverse of the prefix that comes before
//     the palindromic suffix.
//
// Examples:
//
//	MakePalindrome("")     // ""
//	MakePalindrome("cat")  // "catac"
//	MakePalindrome("cata") // "catac"
func MakePalindrome(s string) string {
	panic("not implemented")
}
