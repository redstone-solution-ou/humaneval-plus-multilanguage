func check(t *testing.T, c int, s string, expected int) {
	t.Helper()
	if result := CountUpper(s); result != expected {
		t.Fatalf("case %d: CountUpper(%q) = %d, expected %d", c, s, result, expected)
	}
}
