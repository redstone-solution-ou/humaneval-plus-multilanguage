package solution

import "strings"

// SelectWords returns all the words of s that contain exactly n consonants,
// in the order in which they appear in s. n is a natural number.
//
// If s is empty, SelectWords returns an empty slice.
//
// You may assume that s contains only letters and spaces.
//
// Examples:
//
//	SelectWords("Mary had a little lamb", 4) // []string{"little"}
//	SelectWords("Mary had a little lamb", 3) // []string{"Mary", "lamb"}
//	SelectWords("simple white space", 2)     // []string{}
//	SelectWords("Hello world", 4)            // []string{"world"}
//	SelectWords("Uncle sam", 3)              // []string{"Uncle"}
func SelectWords(s string, n int) []string {
	words := []string{}
	for _, word := range strings.Fields(s) {
		if countConsonants(word) == n {
			words = append(words, word)
		}
	}
	return words
}

// countConsonants returns the number of letters of word that are not vowels.
func countConsonants(word string) int {
	count := 0
	for _, r := range word {
		if !strings.ContainsRune("aeiouAEIOU", r) {
			count++
		}
	}
	return count
}
