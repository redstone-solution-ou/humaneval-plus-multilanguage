import "slices"

func check(t *testing.T, c int, l1, l2, expected []int) {
	t.Helper()
	result := Common(l1, l2)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}
