package solution

// IsNested takes a string that contains only square brackets. It reports
// whether there is a valid subsequence of brackets in which at least one
// bracket is nested.
//
// Examples:
//
//	IsNested("[[]]")           // true
//	IsNested("[]]]]]]][[[[[]") // false
//	IsNested("[][]")           // false
//	IsNested("[]")             // false
//	IsNested("[[][]]")         // true
//	IsNested("[[]][[")         // true
func IsNested(s string) bool {
	// A subsequence need not be contiguous. The shortest nested sequence is
	// "[[]]", and each nested valid sequence holds it, so the answer is
	// whether "[[]]" is a subsequence of s: match it greedily.
	const pattern = "[[]]"
	matched := 0
	for i := 0; i < len(s) && matched < len(pattern); i++ {
		if s[i] == pattern[matched] {
			matched++
		}
	}
	return matched == len(pattern)
}
