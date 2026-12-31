func check(t *testing.T, c int, s string, expected int) {
	t.Helper()
	result := VowelsCount(s)
	if result != expected {
		t.Fatalf("case %d: VowelsCount(%q) = %d, expected %d", c, s, result, expected)
	}
}
