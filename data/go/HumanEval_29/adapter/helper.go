import "slices"

func check(t *testing.T, c int, strs []string, prefix string, expected []string) {
	t.Helper()
	result := FilterByPrefix(strs, prefix)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %q, expected %q", c, result, expected)
	}
}
