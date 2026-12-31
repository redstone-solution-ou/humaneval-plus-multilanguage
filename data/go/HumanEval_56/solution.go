package solution

// CorrectBracketing reports whether every opening bracket in brackets has a
// corresponding closing bracket. The string brackets consists only of the
// characters '<' and '>'.
//
// Examples:
//
//	CorrectBracketing("<")      // false
//	CorrectBracketing("<>")     // true
//	CorrectBracketing("<<><>>") // true
//	CorrectBracketing("><<>")   // false
func CorrectBracketing(brackets string) bool {
	depth := 0
	for _, b := range brackets {
		switch b {
		case '<':
			depth++
		case '>':
			depth--
		}
		if depth < 0 {
			return false
		}
	}
	return depth == 0
}
