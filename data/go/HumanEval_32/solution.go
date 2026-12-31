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
	// Coefficients of the derivative.
	dxs := make([]float64, 0, len(xs))
	for i := 1; i < len(xs); i++ {
		dxs = append(dxs, xs[i]*float64(i))
	}

	// Newton's method from 0.
	x := 0.0
	for iter := 0; iter < 1000; iter++ {
		fx := poly(xs, x)
		if math.Abs(fx) < 1e-5 {
			break
		}
		x -= fx / poly(dxs, x)
	}
	if math.Abs(poly(xs, x)) < 1e-4 {
		return x
	}

	// Newton's method did not converge: bisect instead. The degree is odd,
	// so the polynomial changes sign over a wide enough interval.
	lo, hi := -1.0, 1.0
	flo, fhi := poly(xs, lo), poly(xs, hi)
	for (flo > 0) == (fhi > 0) && flo != 0 && fhi != 0 && !math.IsInf(hi, 0) {
		lo *= 2
		hi *= 2
		flo, fhi = poly(xs, lo), poly(xs, hi)
	}
	if flo == 0 {
		return lo
	}
	if fhi == 0 {
		return hi
	}

	// Keep the point with the smallest residual.
	best, residual := lo, math.Abs(flo)
	if r := math.Abs(fhi); r < residual {
		best, residual = hi, r
	}

	// Bisect until no float64 is left between the two bounds.
	for residual >= 1e-5 {
		mid := lo + (hi-lo)/2
		if mid <= lo || mid >= hi {
			break
		}
		fmid := poly(xs, mid)
		if r := math.Abs(fmid); r < residual {
			best, residual = mid, r
		}
		if (fmid > 0) == (flo > 0) {
			lo = mid
		} else {
			hi = mid
			fhi = fmid
		}
	}
	if residual < 1e-4 {
		return best
	}
	// The rounding errors of the sum exceed the tolerance: return the bound
	// of the final bracket where the polynomial is the closest to 0.
	if math.Abs(poly(xs, lo)) <= math.Abs(poly(xs, hi)) {
		return lo
	}
	return hi
}
