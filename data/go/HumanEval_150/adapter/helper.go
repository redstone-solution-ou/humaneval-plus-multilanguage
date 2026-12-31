func check(t *testing.T, c int, n, x, y, expected int) {
	t.Helper()
	if got := XOrY(n, x, y); got != expected {
		t.Fatalf("case %d: XOrY(%d, %d, %d) = %d, expected %d", c, n, x, y, got, expected)
	}
}
