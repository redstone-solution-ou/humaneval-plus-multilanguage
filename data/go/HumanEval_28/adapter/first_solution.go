package solution

import "strings"

// Concatenate returns the concatenation of all the strings in strs, in order.
// It returns the empty string if strs is empty.
//
// The strings are valid UTF-8 and may contain non-ASCII text. A character is a
// Unicode code point, not a byte or a UTF-16 unit, and every character is kept
// unchanged in the result.
//
// Examples:
//
//	Concatenate([]string{}) // ""
//	Concatenate([]string{"a", "b", "c"}) // "abc"
func Concatenate(strs []string) string {
	return strings.Join(strs, "")
}
