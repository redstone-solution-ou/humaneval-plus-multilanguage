package solution

// AllPrefixes returns all non-empty prefixes of s, from shortest to longest.
// The last prefix is s itself. If s is empty, the result is empty.
//
// A character of s is a Unicode code point, not a byte: each prefix is one
// code point longer than the previous one.
//
// For example:
//
//	AllPrefixes("abc") // []string{"a", "ab", "abc"}
func AllPrefixes(s string) []string {
	prefixes := []string{}
	// Ranging over a string yields the byte offset of each code point, which
	// is also the end of the prefix that precedes it.
	for i := range s {
		if i > 0 {
			prefixes = append(prefixes, s[:i])
		}
	}
	if s != "" {
		prefixes = append(prefixes, s)
	}
	return prefixes
}
