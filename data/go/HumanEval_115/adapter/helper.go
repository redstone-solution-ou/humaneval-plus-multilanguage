func check(t *testing.T, c int, grid [][]int, capacity int, expected int) {
	t.Helper()
	result := MaxFill(grid, capacity)
	if result != expected {
		t.Fatalf("case %d: got %d, expected %d", c, result, expected)
	}
}
