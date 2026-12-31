import "slices"

func check(t *testing.T, c int, x []int, expected []int) {
	t.Helper()
	result := UniqueDigits(x)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}
