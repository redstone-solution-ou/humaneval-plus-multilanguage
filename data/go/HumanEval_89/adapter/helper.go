func check(t *testing.T, c int, s string, expected string) {
	t.Helper()
	result := Encrypt(s)
	if result != expected {
		t.Fatalf("case %d: Encrypt(%q) = %q, expected %q", c, s, result, expected)
	}
}
