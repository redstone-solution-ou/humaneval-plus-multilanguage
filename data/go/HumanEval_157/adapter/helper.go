func check(t *testing.T, c int, sideA, sideB, sideC float64, expected bool) {
	t.Helper()
	got := RightAngleTriangle(sideA, sideB, sideC)
	if got != expected {
		t.Fatalf("case %d: RightAngleTriangle(%v, %v, %v) = %v, expected %v", c, sideA, sideB, sideC, got, expected)
	}
}
