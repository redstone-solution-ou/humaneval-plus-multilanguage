package solution

import (
	"slices"
	"strings"
)

// AntiShuffle returns an ordered version of s.
//
// In the ordered version of a string, every word (words are separated by
// spaces) is replaced by a new word whose characters are arranged in ascending
// order of their character code (ASCII value).
//
// The order of the words and the blank spaces of the sentence are preserved.
//
// For example:
//
//	AntiShuffle("Hi") returns "Hi"
//	AntiShuffle("hello") returns "ehllo"
//	AntiShuffle("Hello World!!!") returns "Hello !!!Wdlor"
func AntiShuffle(s string) string {
	words := strings.Split(s, " ")
	for i, word := range words {
		chars := []rune(word)
		slices.Sort(chars)
		words[i] = string(chars)
	}
	return strings.Join(words, " ")
}
