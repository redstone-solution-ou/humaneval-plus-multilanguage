package solution

import (
	"strings"
	"unicode"
)

// WordsString splits s into words and returns them in order. Words are
// separated by one or more commas or whitespace characters (as defined by
// unicode.IsSpace), and the separators are not part of the words. If s
// contains no words, the result is empty.
//
// For example:
//
//	WordsString("Hi, my name is John") // []string{"Hi", "my", "name", "is", "John"}
//	WordsString("One, two, three, four, five, six") // []string{"One", "two", "three", "four", "five", "six"}
func WordsString(s string) []string {
	return strings.FieldsFunc(s, func(r rune) bool {
		return r == ',' || unicode.IsSpace(r)
	})
}
