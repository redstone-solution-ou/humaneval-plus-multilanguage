package solution

// SeparateParenGroups splits parens, a string containing multiple groups of
// nested parentheses, into its separate groups and returns them in order.
//
// Separate groups are balanced (each opening parenthesis is properly closed)
// and not nested within each other. Any spaces in the input are ignored.
//
// Example:
//
//	SeparateParenGroups("( ) (( )) (( )( ))") // []string{"()", "(())", "(()())"}
func SeparateParenGroups(parens string) []string {
	groups := []string{}
	var current []byte
	depth := 0
	for _, r := range parens {
		switch r {
		case '(':
			depth++
			current = append(current, '(')
		case ')':
			depth--
			current = append(current, ')')
			if depth == 0 {
				groups = append(groups, string(current))
				current = current[:0]
			}
		}
	}
	return groups
}
