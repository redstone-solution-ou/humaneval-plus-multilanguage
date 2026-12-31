import "slices"

func check(t *testing.T, c int, n int, expected []int) {
	t.Helper()
	result := Factorize(n)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: Factorize(%d) = %v, expected %v", c, n, result, expected)
	}
}
