func check(t *testing.T, c int, sentence string, expected string) {
	t.Helper()
	got := WordsInSentence(sentence)
	if got != expected {
		t.Fatalf("case %d: WordsInSentence(%q) = %q, expected %q", c, sentence, got, expected)
	}
}
