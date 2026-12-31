func check(t *testing.T, c int, s string, expected string) {
	t.Helper()
	result := FlipCase(s)
	if result != expected {
		t.Fatalf("case %d: FlipCase(%+q) = %+q, expected %+q", c, s, result, expected)
	}
}
