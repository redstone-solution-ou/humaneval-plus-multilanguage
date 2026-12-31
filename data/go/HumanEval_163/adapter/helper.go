import "slices"

func check(t *testing.T, c int, a, b int, expected []int) {
	t.Helper()
	result := GenerateIntegers(a, b)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: GenerateIntegers(%d, %d) = %v, expected %v", c, a, b, result, expected)
	}
}
