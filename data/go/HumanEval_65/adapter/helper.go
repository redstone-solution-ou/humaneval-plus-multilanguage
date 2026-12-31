func check(t *testing.T, c int, x, shift int, expected string) {
	t.Helper()
	result := CircularShift(x, shift)
	if result != expected {
		t.Fatalf("case %d: CircularShift(%d, %d) = %q, expected %q", c, x, shift, result, expected)
	}
}
