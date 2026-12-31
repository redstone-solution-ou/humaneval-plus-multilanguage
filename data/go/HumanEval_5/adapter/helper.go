import "slices"

func check(t *testing.T, c int, numbers []int, delimiter int, expected []int) {
	t.Helper()
	got := Intersperse(slices.Clone(numbers), delimiter)
	if !slices.Equal(got, expected) {
		t.Fatalf("case %d: Intersperse(%v, %d) = %v, expected %v", c, numbers, delimiter, got, expected)
	}
}
