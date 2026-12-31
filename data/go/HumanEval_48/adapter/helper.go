func check(t *testing.T, c int, text string, expected bool) {
	t.Helper()
	result := IsPalindrome(text)
	if result != expected {
		t.Fatalf("case %d: IsPalindrome(%q) = %v, expected %v", c, text, result, expected)
	}
}
