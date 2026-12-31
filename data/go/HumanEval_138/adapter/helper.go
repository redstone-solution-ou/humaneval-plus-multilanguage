func check(t *testing.T, c int, n int, expected bool) {
	t.Helper()
	result := IsEqualToSumEven(n)
	if result != expected {
		t.Fatalf("case %d: IsEqualToSumEven(%d) = %t, expected %t", c, n, result, expected)
	}
}
