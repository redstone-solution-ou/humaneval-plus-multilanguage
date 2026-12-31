import "slices"

func check(t *testing.T, c int, n int, expected []int) {
	t.Helper()
	result := CountUpTo(n)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: CountUpTo(%d) = %v, expected %v", c, n, result, expected)
	}
}
