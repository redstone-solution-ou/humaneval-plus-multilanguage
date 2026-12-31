package solution

import "strings"

// ReverseDelete deletes from s every character that also appears in c, then
// checks whether the resulting string is a palindrome.
//
// A string is a palindrome if it reads the same backward as forward.
// Characters are Unicode code points.
//
// It returns the resulting string and whether that string is a palindrome.
//
// Examples:
//
//	ReverseDelete("abcde", "ae")     // returns "bcd", false
//	ReverseDelete("abcdef", "b")     // returns "acdef", false
//	ReverseDelete("abcdedcba", "ab") // returns "cdedc", true
func ReverseDelete(s, c string) (string, bool) {
	result := strings.Map(func(r rune) rune {
		if strings.ContainsRune(c, r) {
			return -1
		}
		return r
	}, s)
	return result, isPalindrome(result)
}

// isPalindrome reports whether s reads the same backward as forward.
func isPalindrome(s string) bool {
	runes := []rune(s)
	for i, j := 0, len(runes)-1; i < j; i, j = i+1, j-1 {
		if runes[i] != runes[j] {
			return false
		}
	}
	return true
}
