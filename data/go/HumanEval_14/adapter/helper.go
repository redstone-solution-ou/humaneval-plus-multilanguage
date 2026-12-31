import "slices"

func check(t *testing.T, c int, s string, expected []string) {
	t.Helper()
	result := AllPrefixes(s)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: AllPrefixes(%q) = %q, expected %q", c, s, result, expected)
	}
}
