import "slices"

func check(t *testing.T, c int, parenString string, expected []int) {
	t.Helper()
	result := ParseNestedParens(parenString)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: ParseNestedParens(%q) = %v, expected %v", c, parenString, result, expected)
	}
}
