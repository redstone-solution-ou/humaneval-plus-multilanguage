import "slices"

func check(t *testing.T, c int, s string, n int, expected []string) {
	t.Helper()
	result := SelectWords(s, n)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: SelectWords(%q, %d) = %q, expected %q", c, s, n, result, expected)
	}
}
