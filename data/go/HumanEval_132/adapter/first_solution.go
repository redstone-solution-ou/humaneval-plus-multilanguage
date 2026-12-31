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
	// A nested valid subsequence exists if and only if "[[]]" is a
	// subsequence of s, so match it greedily.
	const pattern = "[[]]"
	matched := 0
	for i := 0; i < len(s); i++ {
		if s[i] == pattern[matched] {
			matched++
			if matched == len(pattern) {
				return true
			}
		}
	}
	return false
}
