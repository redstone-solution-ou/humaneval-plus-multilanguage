func check(t *testing.T, c int, a, b string, expected string) {
	t.Helper()
	result := StringXor(a, b)
	if result != expected {
		t.Fatalf("case %d: StringXor(%q, %q) = %q, expected %q", c, a, b, result, expected)
	}
}
