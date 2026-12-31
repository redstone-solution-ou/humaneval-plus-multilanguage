import "slices"

func check(t *testing.T, c int, lst []string, expected []string) {
	t.Helper()
	result := OddCount(lst)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %q, expected %q", c, result, expected)
	}
}
