package solution

import "strings"

// RemoveVowels returns text with all vowels (a, e, i, o, u, in either case)
// removed.
//
// Examples:
//
//	RemoveVowels("") == ""
//	RemoveVowels("abcdef\nghijklm") == "bcdf\nghjklm"
//	RemoveVowels("abcdef") == "bcdf"
//	RemoveVowels("aaaaa") == ""
//	RemoveVowels("aaBAA") == "B"
//	RemoveVowels("zbcd") == "zbcd"
func RemoveVowels(text string) string {
	var sb strings.Builder
	sb.Grow(len(text))
	// Vowels are ASCII, so filtering bytes never splits a UTF-8 sequence.
	for i := 0; i < len(text); i++ {
		switch text[i] {
		case 'a', 'e', 'i', 'o', 'u', 'A', 'E', 'I', 'O', 'U':
		default:
			sb.WriteByte(text[i])
		}
	}
	return sb.String()
}
