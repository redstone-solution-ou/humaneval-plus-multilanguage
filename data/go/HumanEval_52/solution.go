package solution

// BelowThreshold reports whether all numbers in the slice l are strictly below
// the threshold t.
//
// Examples:
//
//	BelowThreshold([]float64{1, 2, 4, 10}, 100) // true
//	BelowThreshold([]float64{1, 20, 4, 10}, 5)  // false
func BelowThreshold(l []float64, t float64) bool {
	for _, x := range l {
		if x >= t {
			return false
		}
	}
	return true
}
