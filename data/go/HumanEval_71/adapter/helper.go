import "math"

func check(t *testing.T, c int, sideA, sideB, sideC, expected float64) {
	t.Helper()
	result := TriangleArea(sideA, sideB, sideC)
	if !(math.Abs(result-expected) <= 1e-06+1e-7*math.Abs(expected)) {
		t.Fatalf("case %d: TriangleArea(%v, %v, %v) = %v, expected %v", c, sideA, sideB, sideC, result, expected)
	}
}
