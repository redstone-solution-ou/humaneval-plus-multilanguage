func check(t *testing.T, c int, numbers []any, expected int) {
	t.Helper()
	result := DoubleTheDifference(numbers)
	if result != expected {
		t.Fatalf("case %d: got %d, expected %d", c, result, expected)
	}
}
