import "slices"

func check(t *testing.T, c int, s string, expected []string) {
	t.Helper()
	result := WordsString(s)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: WordsString(%q) = %q, expected %q", c, s, result, expected)
	}
}
