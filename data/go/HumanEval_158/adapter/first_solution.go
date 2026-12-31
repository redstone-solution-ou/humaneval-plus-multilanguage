package solution

// FindMax returns the word with the maximum number of unique characters
// in words, a list of different words. If several words have the maximum
// number of unique characters, it returns the one that comes first in
// lexicographical order.
//
// Examples:
//
//	FindMax([]string{"name", "of", "string"}) == "string"
//	FindMax([]string{"name", "enam", "game"}) == "enam"
//	FindMax([]string{"aaaaaaa", "bb", "cc"}) == "aaaaaaa"
func FindMax(words []string) string {
	best, bestCount := "", -1
	for _, word := range words {
		count := countUnique(word)
		if count > bestCount || (count == bestCount && word < best) {
			best, bestCount = word, count
		}
	}
	return best
}

// countUnique returns the number of distinct characters in s.
func countUnique(s string) int {
	seen := make(map[rune]struct{})
	for _, r := range s {
		seen[r] = struct{}{}
	}
	return len(seen)
}
