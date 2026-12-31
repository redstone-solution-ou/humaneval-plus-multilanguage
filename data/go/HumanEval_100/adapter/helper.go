import "slices"

func check(t *testing.T, c int, n int, expected []int) {
	t.Helper()
	got := MakeAPile(n)
	if !slices.Equal(got, expected) {
		t.Fatalf("case %d: MakeAPile(%d) = %v, expected %v", c, n, got, expected)
	}
}
