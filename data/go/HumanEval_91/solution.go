package solution

import (
	"strings"
	"unicode"
)

// IsBored takes a string of words and counts the number of boredoms.
// A boredom is a sentence that starts with the word "I".
// Sentences are delimited by '.', '?' or '!'.
//
// For example:
//
//	IsBored("Hello world") // 0
//	IsBored("The sky is blue. The sun is shining. I love this weather") // 1
func IsBored(s string) int {
	count := 0
	for {
		s = strings.TrimLeftFunc(s, unicode.IsSpace)
		if strings.HasPrefix(s, "I ") {
			count++
		}
		i := strings.IndexAny(s, ".?!")
		if i < 0 {
			return count
		}
		s = s[i+1:]
	}
}
