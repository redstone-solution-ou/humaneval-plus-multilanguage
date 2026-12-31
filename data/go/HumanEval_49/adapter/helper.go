func check(t *testing.T, c int, n, p int, expected int) {
	t.Helper()
	if got := Modp(n, p); got != expected {
		t.Fatalf("case %d: Modp(%d, %d) = %d, expected %d", c, n, p, got, expected)
	}
}
