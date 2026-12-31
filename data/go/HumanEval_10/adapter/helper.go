func check(t *testing.T, c int, s string, expected string) {
	t.Helper()
	result := MakePalindrome(s)
	if result != expected {
		t.Fatalf("case %d: MakePalindrome(%q) = %q, expected %q", c, s, result, expected)
	}
}
