func check(t *testing.T, c int, a, b int, expected int) {
	t.Helper()
	result := Multiply(a, b)
	if result != expected {
		t.Fatalf("case %d: Multiply(%d, %d) = %d, expected %d", c, a, b, result, expected)
	}
}
