func check(t *testing.T, c int, n int, expected bool) {
	t.Helper()
	got := IsPrime(n)
	if got != expected {
		t.Fatalf("case %d: IsPrime(%d) = %t, expected %t", c, n, got, expected)
	}
}
