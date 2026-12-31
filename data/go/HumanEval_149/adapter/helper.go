import "slices"

func check(t *testing.T, c int, words []string, expected []string) {
	t.Helper()
	result := SortedListSum(words)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %q, expected %q", c, result, expected)
	}
}
