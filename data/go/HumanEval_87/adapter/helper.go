import "slices"

func check(t *testing.T, c int, lst [][]int, x int, expected []Coord) {
	t.Helper()
	got := GetRow(lst, x)
	if !slices.Equal(got, expected) {
		t.Fatalf("case %d: got %v, expected %v", c, got, expected)
	}
}
