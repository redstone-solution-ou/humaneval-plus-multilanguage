func check(t *testing.T, c int, txt string, expected bool) {
	t.Helper()
	result := CheckIfLastCharIsALetter(txt)
	if result != expected {
		t.Fatalf("case %d: CheckIfLastCharIsALetter(%q) = %t, expected %t", c, txt, result, expected)
	}
}
