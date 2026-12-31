package solution

import "unicode/utf8"

// Strlen returns the length of s in characters. A character is a Unicode
// code point, not a byte or a UTF-16 unit.
//
// Examples:
//
//	Strlen("")    // 0
//	Strlen("abc") // 3
//	Strlen("é")   // 1
func Strlen(s string) int {
	return utf8.RuneCountInString(s)
}
