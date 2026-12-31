package solution

import "strings"

// FilterByPrefix returns the strings of strs that start with the given prefix,
// in their original order and with duplicates kept. Every string starts with
// the empty prefix. If no string matches, the result is empty (nil or a slice
// of length zero).
//
// The strings are valid UTF-8 and may hold non-ASCII text. A character is a
// Unicode code point, not a byte or a UTF-16 unit. Characters are compared
// exactly, with no case folding or Unicode normalization.
//
// Examples:
//
//	FilterByPrefix([]string{}, "a") // []string{}
//	FilterByPrefix([]string{"abc", "bcd", "cde", "array"}, "a") // []string{"abc", "array"}
func FilterByPrefix(strs []string, prefix string) []string {
	result := []string{}
	for _, s := range strs {
		// For valid UTF-8, a byte prefix is also a code point prefix.
		if strings.HasPrefix(s, prefix) {
			result = append(result, s)
		}
	}
	return result
}
