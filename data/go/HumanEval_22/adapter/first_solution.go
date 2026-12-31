package solution

// FilterIntegers returns the elements of values whose dynamic type is int,
// in their original order. Values of any other type are dropped, and nested
// slices and maps are not searched.
//
// Examples:
//
//	FilterIntegers([]any{"a", 3.14, 5})                               // []int{5}
//	FilterIntegers([]any{1, 2, 3, "abc", map[string]any{}, []any{}}) // []int{1, 2, 3}
func FilterIntegers(values []any) []int {
	result := []int{}
	for _, v := range values {
		if n, ok := v.(int); ok {
			result = append(result, n)
		}
	}
	return result
}
