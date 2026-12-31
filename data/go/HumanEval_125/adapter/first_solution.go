package solution

import (
	"strings"
	"unicode"
)

// SplitWords splits txt into words and returns them as a []string.
//
// If txt contains whitespace, it is split on whitespace. Otherwise, if txt
// contains commas, it is split on commas. In both cases, empty words are
// omitted from the result.
//
// If txt contains neither whitespace nor commas, SplitWords instead returns,
// as an int, the number of lower-case letters in txt that have an odd position
// in the alphabet, where 'a' is at position 0, 'b' is at position 1, ...,
// and 'z' is at position 25.
//
// The dynamic type of the result is therefore always either []string or int.
//
// Examples:
//
//	SplitWords("Hello world!") // []string{"Hello", "world!"}
//	SplitWords("Hello,world!") // []string{"Hello", "world!"}
//	SplitWords("abcdef")       // 3
func SplitWords(txt string) any {
	if strings.ContainsFunc(txt, unicode.IsSpace) {
		return strings.Fields(txt)
	}
	if strings.Contains(txt, ",") {
		return strings.FieldsFunc(txt, func(r rune) bool { return r == ',' })
	}
	count := 0
	for _, r := range txt {
		if r >= 'a' && r <= 'z' && (r-'a')%2 == 1 {
			count++
		}
	}
	return count
}
