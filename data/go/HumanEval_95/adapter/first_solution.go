package solution

import "unicode"

// CheckDictCase reports whether all keys of dict are in lower case or all keys
// of dict are in upper case. It returns false if dict is empty.
//
// A key is in lower case if it has at least one letter and all its letters are
// lower case, and it is in upper case if it has at least one letter and all its
// letters are upper case. Other characters, such as digits and underscores, are
// ignored. The values of dict do not matter.
//
// Examples:
//
//	CheckDictCase(map[string]any{"a": "apple", "b": "banana"}) // true
//	CheckDictCase(map[string]any{"a": "apple", "A": "banana", "B": "banana"}) // false
//	CheckDictCase(map[string]any{"a": "apple", "8": "banana"}) // false
//	CheckDictCase(map[string]any{"Name": "John", "Age": "36", "City": "Houston"}) // false
//	CheckDictCase(map[string]any{"STATE": "NC", "ZIP": "12345"}) // true
func CheckDictCase(dict map[string]any) bool {
	if len(dict) == 0 {
		return false
	}
	allLower, allUpper := true, true
	for key := range dict {
		lower, upper := keyCase(key)
		allLower = allLower && lower
		allUpper = allUpper && upper
		if !allLower && !allUpper {
			return false
		}
	}
	return true
}

// keyCase reports whether key is in lower case and whether it is in upper case.
// Both results are false if key has mixed case or no cased letters.
func keyCase(key string) (lower, upper bool) {
	hasLower, hasUpper := false, false
	for _, r := range key {
		switch {
		case unicode.IsTitle(r):
			return false, false
		case unicode.IsLower(r):
			hasLower = true
		case unicode.IsUpper(r):
			hasUpper = true
		}
	}
	return hasLower && !hasUpper, hasUpper && !hasLower
}
