// check tests one case. want is the expected binary string, or -1 when
// RoundedAvg must return "", false.
func check(t *testing.T, c int, n, m int, want any) {
	t.Helper()
	got, ok := RoundedAvg(n, m)
	if s, isString := want.(string); isString {
		if !ok || got != s {
			t.Fatalf("case %d: RoundedAvg(%d, %d) = %q, %t; want %q, true", c, n, m, got, ok, s)
		}
		return
	}
	if ok || got != "" {
		t.Fatalf("case %d: RoundedAvg(%d, %d) = %q, %t; want \"\", false", c, n, m, got, ok)
	}
}
