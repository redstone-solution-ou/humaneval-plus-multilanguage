package solution

import (
	"strings"
	"unicode"
)

// Encode encodes message by swapping the case of every letter and replacing
// every vowel with the letter that appears 2 places ahead of that vowel in the
// English alphabet. Characters that are not letters, such as spaces, are left
// unchanged.
//
// You may assume that the message contains only letters and spaces.
//
// Examples:
//
//	Encode("test")              // "TGST"
//	Encode("This is a message") // "tHKS KS C MGSSCGG"
func Encode(message string) string {
	return strings.Map(func(r rune) rune {
		switch {
		case unicode.IsUpper(r):
			r = unicode.ToLower(r)
		case unicode.IsLower(r):
			r = unicode.ToUpper(r)
		}
		if isVowel(r) {
			r += 2
		}
		return r
	}, message)
}

// isVowel reports whether r is an English vowel, in either case.
func isVowel(r rune) bool {
	switch r {
	case 'a', 'e', 'i', 'o', 'u', 'A', 'E', 'I', 'O', 'U':
		return true
	}
	return false
}
