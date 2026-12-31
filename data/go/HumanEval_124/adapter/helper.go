func check(t *testing.T, c int, date string, expected bool) {
	t.Helper()
	result := ValidDate(date)
	if result != expected {
		t.Fatalf("case %d: ValidDate(%q) = %t, expected %t", c, date, result, expected)
	}
}
