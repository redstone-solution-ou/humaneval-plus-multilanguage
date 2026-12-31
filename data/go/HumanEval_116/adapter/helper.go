import "slices"

func check(t *testing.T, c int, arr []int, expected []int) {
	t.Helper()
	input := slices.Clone(arr)
	result := SortArray(arr)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: SortArray(%v) = %v, expected %v", c, input, result, expected)
	}
}
