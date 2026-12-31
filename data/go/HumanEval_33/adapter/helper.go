import "slices"

func check(t *testing.T, c int, l []int, expected []int) {
	t.Helper()
	result := SortThird(l)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}
