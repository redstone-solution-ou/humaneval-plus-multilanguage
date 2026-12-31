func check(t *testing.T, c int, q []int, w int, expected bool) {
	t.Helper()
	result := WillItFly(q, w)
	if result != expected {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}
