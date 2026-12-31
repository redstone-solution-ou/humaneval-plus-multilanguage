func check(t *testing.T, c int, strs []string, want string, wantOK bool) {
	t.Helper()
	got, ok := Longest(strs)
	if got != want || ok != wantOK {
		t.Fatalf("case %d: got (%q, %t), expected (%q, %t)", c, got, ok, want, wantOK)
	}
}
