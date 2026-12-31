import (
	"math"
	"slices"
)

// sumTerms adds the terms xs[i] * x^i left to right, in doubles.
func sumTerms(xs []float64, x float64) float64 {
	sum := 0.0
	for i, coeff := range xs {
		sum += coeff * math.Pow(x, float64(i))
	}
	return sum
}

// bracketsZero reports whether the sum of the terms at x - d and at x + d
// have opposite signs, or one of them is 0, with d = 1e-6 * max(1, |x|):
// then a zero lies within d of x, even when the rounding errors of the sum
// exceed the tolerance.
func bracketsZero(xs []float64, x float64) bool {
	if math.IsNaN(x) || math.IsInf(x, 0) {
		return false
	}
	d := 1e-6 * math.Max(1, math.Abs(x))
	below := sumTerms(xs, x-d)
	above := sumTerms(xs, x+d)
	if below == 0 || above == 0 {
		return true
	}
	return (below < 0 && above > 0) || (below > 0 && above < 0)
}

func check(t *testing.T, c int, xs []float64, expected float64) {
	t.Helper()
	got := FindZero(slices.Clone(xs))
	value := sumTerms(xs, got)
	// The negated comparison also rejects NaN.
	if !(math.Abs(value) <= 1e-4) && !bracketsZero(xs, got) {
		t.Fatalf("case %d: FindZero(%v) = %v, where the sum of the terms is %v; expected a zero, such as %v", c, xs, got, value, expected)
	}
}
