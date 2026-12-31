package solution

import "maps"

// SameChars reports whether two words have the same set of characters,
// regardless of how many times or in which order each character appears.
//
// Examples:
//
//	SameChars("eabcdzzzz", "dddzzzzzzzddeddabc") // true
//	SameChars("abcd", "dddddddabc")              // true
//	SameChars("dddddddabc", "abcd")              // true
//	SameChars("eabcd", "dddddddabc")             // false
//	SameChars("abcd", "dddddddabce")             // false
//	SameChars("eabcdzzzz", "dddzzzzzzzddddabc")  // false
func SameChars(s0, s1 string) bool {
	return maps.Equal(charSet(s0), charSet(s1))
}

// charSet returns the set of characters in s.
func charSet(s string) map[rune]bool {
	set := make(map[rune]bool)
	for _, r := range s {
		set[r] = true
	}
	return set
}
