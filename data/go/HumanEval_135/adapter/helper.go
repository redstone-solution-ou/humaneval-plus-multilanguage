func check(t *testing.T, c int, arr []float64, expected int) {
	t.Helper()
	result := CanArrange(arr)
	if result != expected {
		t.Fatalf("case %d: got %d, expected %d", c, result, expected)
	}
}
