func check(t *testing.T, c int, text string, wantHash string, wantOK bool) {
	t.Helper()
	gotHash, gotOK := StringToMD5(text)
	if gotHash != wantHash || gotOK != wantOK {
		t.Fatalf("case %d: got (%q, %t), expected (%q, %t)", c, gotHash, gotOK, wantHash, wantOK)
	}
}
