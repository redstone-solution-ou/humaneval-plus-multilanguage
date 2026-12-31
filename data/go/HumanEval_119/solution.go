package solution

// MatchParens takes a slice of two strings, both of which consist only of
// open parentheses '(' and close parentheses ')'. It checks whether the two
// strings can be concatenated in some order so that the resulting string is
// good.
//
// A string s is considered good if and only if all parentheses in s are
// balanced. For example, the string "(())()" is good, while the string "())"
// is not.
//
// It returns "Yes" if there is a way to make a good string, and "No"
// otherwise.
//
// Examples:
//
//	MatchParens([]string{"()(", ")"}) == "Yes"
//	MatchParens([]string{")", ")"}) == "No"
func MatchParens(lst []string) string {
	if isBalanced(lst[0]+lst[1]) || isBalanced(lst[1]+lst[0]) {
		return "Yes"
	}
	return "No"
}

// isBalanced reports whether all parentheses in s are balanced.
func isBalanced(s string) bool {
	depth := 0
	for _, r := range s {
		if r == '(' {
			depth++
		} else {
			depth--
		}
		if depth < 0 {
			return false
		}
	}
	return depth == 0
}
