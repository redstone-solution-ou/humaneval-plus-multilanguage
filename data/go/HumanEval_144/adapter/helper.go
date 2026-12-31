func check(t *testing.T, c int, x, n string, want bool) {
	t.Helper()
	if got := Simplify(x, n); got != want {
		t.Fatalf("case %d: Simplify(%q, %q) = %t, want %t", c, x, n, got, want)
	}
}
