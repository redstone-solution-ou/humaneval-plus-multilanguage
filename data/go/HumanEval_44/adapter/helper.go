func check(t *testing.T, c int, x, base int, expected string) {
	t.Helper()
	result := ChangeBase(x, base)
	if result != expected {
		t.Fatalf("case %d: ChangeBase(%d, %d) = %q, expected %q", c, x, base, result, expected)
	}
}
