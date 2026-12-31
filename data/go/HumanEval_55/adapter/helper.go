func check(t *testing.T, c int, n int, expected int) {
	t.Helper()
	got := Fib(n)
	if got != expected {
		t.Fatalf("case %d: Fib(%d) = %d, expected %d", c, n, got, expected)
	}
}
