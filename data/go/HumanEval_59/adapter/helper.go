func check(t *testing.T, c int, n int, expected int) {
	t.Helper()
	result := LargestPrimeFactor(n)
	if result != expected {
		t.Fatalf("case %d: LargestPrimeFactor(%d) = %d, expected %d", c, n, result, expected)
	}
}
