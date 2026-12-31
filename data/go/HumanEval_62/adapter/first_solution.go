package solution

// Derivative returns the derivative of a polynomial, in the same form as its
// input.
//
// xs holds the coefficients of the polynomial, from the constant term up:
// xs[0] + xs[1]*x + xs[2]*x^2 + ...
//
// The derivative of a constant or of an empty polynomial is an empty slice.
//
// Examples:
//
//	Derivative([]float64{3, 1, 2, 4, 5}) // returns []float64{1, 4, 12, 20}
//	Derivative([]float64{1, 2, 3})       // returns []float64{2, 6}
func Derivative(xs []float64) []float64 {
	if len(xs) <= 1 {
		return []float64{}
	}
	result := make([]float64, len(xs)-1)
	for i := range result {
		result[i] = float64(i+1) * xs[i+1]
	}
	return result
}
