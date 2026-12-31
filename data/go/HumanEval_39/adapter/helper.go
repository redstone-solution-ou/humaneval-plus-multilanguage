func check(t *testing.T, c int, n int, expected int) {
	t.Helper()
	result := PrimeFib(n)
	if result != expected {
		t.Fatalf("case %d: PrimeFib(%d) = %d, expected %d", c, n, result, expected)
	}
}
