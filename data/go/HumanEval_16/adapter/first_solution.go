package solution

import "unicode"

// CountDistinctCharacters returns the number of distinct characters in s,
// regardless of case.
//
// A character is a Unicode code point (a rune), not a byte or a UTF-16 unit.
// Two characters are the same if their lower-case forms, as given by
// unicode.ToLower, are equal.
//
// Examples:
//
//	CountDistinctCharacters("xyzXYZ") // 3
//	CountDistinctCharacters("Jerry")  // 4
func CountDistinctCharacters(s string) int {
	seen := make(map[rune]struct{})
	for _, r := range s {
		seen[unicode.ToLower(r)] = struct{}{}
	}
	return len(seen)
}
