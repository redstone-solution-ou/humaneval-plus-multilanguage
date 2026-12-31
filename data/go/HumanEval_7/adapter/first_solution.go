package solution

import "strings"

// FilterBySubstring returns the strings of strs that contain the given
// substring, in their original order. If no string matches, the result is empty.
//
// Examples:
//
//	FilterBySubstring([]string{}, "a") // []string{}
//	FilterBySubstring([]string{"abc", "bacd", "cde", "array"}, "a") // []string{"abc", "bacd", "array"}
func FilterBySubstring(strs []string, substring string) []string {
	result := []string{}
	for _, s := range strs {
		if strings.Contains(s, substring) {
			result = append(result, s)
		}
	}
	return result
}
