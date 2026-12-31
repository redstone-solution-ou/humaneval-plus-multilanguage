package solution

import "unicode/utf8"

// Longest returns the longest string in strs. If several strings share the
// greatest length, it returns the first of them.
//
// The length of a string is its number of characters, where a character is a
// Unicode code point, not a byte or a UTF-16 unit.
//
// The result ok reports whether there is a longest string: if strs is empty,
// Longest returns "", false.
//
// Examples:
//
//	Longest([]string{})                 // "", false
//	Longest([]string{"a", "b", "c"})    // "a", true
//	Longest([]string{"a", "bb", "ccc"}) // "ccc", true
func Longest(strs []string) (longest string, ok bool) {
	maxLen := -1
	for _, s := range strs {
		if n := utf8.RuneCountInString(s); n > maxLen {
			longest, maxLen = s, n
		}
	}
	return longest, maxLen >= 0
}
