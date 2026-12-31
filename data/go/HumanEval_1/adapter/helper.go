import "slices"

func check(t *testing.T, c int, parens string, expected []string) {
	t.Helper()
	result := SeparateParenGroups(parens)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %q, expected %q", c, result, expected)
	}
}
