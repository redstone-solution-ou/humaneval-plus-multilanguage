package solution

import "strings"

// GetClosestVowel returns the vowel closest to the right end of word that
// stands between two consonants. The case of the letters is preserved.
//
// Vowels at the beginning and at the end of word don't count. If no vowel
// meets the condition, GetClosestVowel returns the empty string.
//
// You may assume that word contains English letters only.
//
// Examples:
//
//	GetClosestVowel("yogurt") // "u"
//	GetClosestVowel("FULL")   // "U"
//	GetClosestVowel("quick")  // ""
//	GetClosestVowel("ab")     // ""
func GetClosestVowel(word string) string {
	for i := len(word) - 2; i > 0; i-- {
		if isVowel(word[i]) && !isVowel(word[i-1]) && !isVowel(word[i+1]) {
			return word[i : i+1]
		}
	}
	return ""
}

// isVowel reports whether c is an English vowel, in either case.
func isVowel(c byte) bool {
	return strings.IndexByte("aeiouAEIOU", c) >= 0
}
