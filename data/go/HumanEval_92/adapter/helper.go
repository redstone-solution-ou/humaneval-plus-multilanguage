import "math"

// The float64 literals of the cases can need math (for example for -0.0).
var _ = math.Copysign

func check(t *testing.T, c int, x, y, z any, expected bool) {
	t.Helper()
	got := AnyInt(x, y, z)
	if got != expected {
		t.Fatalf("case %d: AnyInt(%#v, %#v, %#v) = %v, expected %v", c, x, y, z, got, expected)
	}
}
