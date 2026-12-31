import "math"

func check(t *testing.T, c int, n int, expected []float64) {
	t.Helper()
	result := Tri(n)
	if len(result) != len(expected) {
		t.Fatalf("case %d: Tri(%d) = %v, expected %v", c, n, result, expected)
	}
	for i, want := range expected {
		if !(math.Abs(result[i]-want) <= 1e-06+1e-7*math.Abs(want)) {
			t.Fatalf("case %d: Tri(%d) = %v, expected %v (mismatch at index %d)", c, n, result, expected, i)
		}
	}
}
