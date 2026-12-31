package solution

import (
	"strconv"
	"strings"
)

// StringSequence returns a string containing the space-delimited numbers
// from 0 up to and including n.
//
// Examples:
//
//	StringSequence(0) // "0"
//	StringSequence(5) // "0 1 2 3 4 5"
func StringSequence(n int) string {
	var sb strings.Builder
	for i := 0; i <= n; i++ {
		if i > 0 {
			sb.WriteByte(' ')
		}
		sb.WriteString(strconv.Itoa(i))
	}
	return sb.String()
}
