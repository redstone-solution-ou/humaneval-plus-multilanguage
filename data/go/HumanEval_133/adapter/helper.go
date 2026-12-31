func check(t *testing.T, c int, lst []float64, expected int) {
	t.Helper()
	result := SumSquares(lst)
	if result != expected {
		t.Fatalf("case %d: got %d, expected %d", c, result, expected)
	}
}
