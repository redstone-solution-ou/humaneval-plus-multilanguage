package solution

import "strings"

// CycPatternCheck reports whether b, or any rotation of b, is a substring of a.
//
// Examples:
//
//	CycPatternCheck("abcd", "abd")      // false
//	CycPatternCheck("hello", "ell")     // true
//	CycPatternCheck("whassup", "psus")  // false
//	CycPatternCheck("abab", "baa")      // true
//	CycPatternCheck("efef", "eeff")     // false
//	CycPatternCheck("himenss", "simen") // true
func CycPatternCheck(a, b string) bool {
	if b == "" {
		return true
	}
	if len(b) > len(a) {
		return false
	}
	// Ranging over the string yields rune boundaries only.
	for i := range b {
		if strings.Contains(a, b[i:]+b[:i]) {
			return true
		}
	}
	return false
}
