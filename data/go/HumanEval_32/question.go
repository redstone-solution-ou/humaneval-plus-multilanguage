package solution

import "math"

// poly evaluates the polynomial with coefficients xs at the point x.
// It returns xs[0] + xs[1]*x + xs[2]*x^2 + ... + xs[n]*x^n.
func poly(xs []float64, x float64) float64 {
	sum := 0.0
	for i, coeff := range xs {
		sum += coeff * math.Pow(x, float64(i))
	}
	return sum
}

// FindZero returns a zero of the polynomial with coefficients xs, that is,
// a point x such that poly(xs, x) = 0.
//
// FindZero returns only one zero, even if there are many. Moreover, xs must
// have an even number of coefficients and its last coefficient, the one of
// the highest degree, must be non-zero, as this guarantees a solution.
//
// Examples (results rounded to 2 decimal places):
//
//	FindZero([]float64{1, 2})           // -0.5, f(x) = 1 + 2x
//	FindZero([]float64{-6, 11, -6, 1})  // 1.0, (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
func FindZero(xs []float64) float64 {
	panic("not implemented")
}
