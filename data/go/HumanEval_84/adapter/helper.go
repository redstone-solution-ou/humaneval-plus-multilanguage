func check(t *testing.T, c int, n int, expected string) {
	t.Helper()
	result := Solve(n)
	if result != expected {
		t.Fatalf("case %d: Solve(%d) = %q, expected %q", c, n, result, expected)
	}
}
