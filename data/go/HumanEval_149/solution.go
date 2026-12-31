package solution

import (
	"cmp"
	"slices"
	"strings"
	"unicode/utf8"
)

// SortedListSum returns the words that have an even length, in sorted order.
// Words with an odd length are left out.
//
// The result is sorted by ascending word length, and words of the same length
// are sorted alphabetically (in the standard Go string order). The length of a
// word is its number of characters (runes). The input may contain duplicates,
// which are kept in the result. The input slice is not modified.
//
// For example:
//
//	SortedListSum([]string{"aa", "a", "aaa"})       // returns []string{"aa"}
//	SortedListSum([]string{"ab", "a", "aaa", "cd"}) // returns []string{"ab", "cd"}
func SortedListSum(words []string) []string {
	result := make([]string, 0, len(words))
	for _, w := range words {
		if utf8.RuneCountInString(w)%2 == 0 {
			result = append(result, w)
		}
	}
	slices.SortFunc(result, func(a, b string) int {
		return cmp.Or(
			cmp.Compare(utf8.RuneCountInString(a), utf8.RuneCountInString(b)),
			strings.Compare(a, b),
		)
	})
	return result
}
