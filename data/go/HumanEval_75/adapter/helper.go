func check(t *testing.T, c int, a int, expected bool) {
	t.Helper()
	result := IsMultiplyPrime(a)
	if result != expected {
		t.Fatalf("case %d: IsMultiplyPrime(%d) = %t, expected %t", c, a, result, expected)
	}
}
