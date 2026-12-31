import "slices"

func check(t *testing.T, c int, lst1, lst2, expected []string) {
	t.Helper()
	result := TotalMatch(lst1, lst2)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %q, expected %q", c, result, expected)
	}
}
