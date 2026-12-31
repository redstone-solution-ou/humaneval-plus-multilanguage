package solution

import "strings"

// ParseNestedParens takes a string that holds multiple groups of nested
// parentheses separated by spaces. For each group, in order, it returns the
// deepest level of nesting of the parentheses.
//
// For example, (()()) has a maximum of two levels of nesting, while ((()))
// has three.
//
// Example:
//
//	ParseNestedParens("(()()) ((())) () ((())()())") // []int{2, 3, 1, 3}
func ParseNestedParens(parenString string) []int {
	groups := strings.Fields(parenString)
	depths := make([]int, 0, len(groups))
	for _, group := range groups {
		depths = append(depths, maxDepth(group))
	}
	return depths
}

// maxDepth returns the deepest level of nesting in a single group.
func maxDepth(group string) int {
	depth, deepest := 0, 0
	for _, r := range group {
		switch r {
		case '(':
			depth++
			deepest = max(deepest, depth)
		case ')':
			depth--
		}
	}
	return deepest
}
