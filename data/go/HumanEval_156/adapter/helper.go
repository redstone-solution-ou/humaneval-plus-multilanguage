func check(t *testing.T, c int, number int, expected string) {
	t.Helper()
	result := IntToMiniRoman(number)
	if result != expected {
		t.Fatalf("case %d: IntToMiniRoman(%d) = %q, expected %q", c, number, result, expected)
	}
}
