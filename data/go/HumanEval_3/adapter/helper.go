func check(t *testing.T, c int, operations []int, expected bool) {
	t.Helper()
	result := BelowZero(operations)
	if result != expected {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}
