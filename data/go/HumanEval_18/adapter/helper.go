func check(t *testing.T, c int, s, substr string, expected int) {
	t.Helper()
	got := HowManyTimes(s, substr)
	if got != expected {
		t.Fatalf("case %d: HowManyTimes(%q, %q) = %d, expected %d", c, s, substr, got, expected)
	}
}
