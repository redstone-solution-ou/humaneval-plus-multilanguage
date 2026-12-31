func check(t *testing.T, c int, a, b, expected int) {
	t.Helper()
	if result := GreatestCommonDivisor(a, b); result != expected {
		t.Fatalf("case %d: GreatestCommonDivisor(%d, %d) = %d, expected %d", c, a, b, result, expected)
	}
}
