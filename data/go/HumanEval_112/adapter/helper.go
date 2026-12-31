func check(t *testing.T, c int, s, chars, wantResult string, wantPalindrome bool) {
	t.Helper()
	gotResult, gotPalindrome := ReverseDelete(s, chars)
	if gotResult != wantResult || gotPalindrome != wantPalindrome {
		t.Fatalf("case %d: ReverseDelete(%q, %q) = (%q, %t), expected (%q, %t)",
			c, s, chars, gotResult, gotPalindrome, wantResult, wantPalindrome)
	}
}
