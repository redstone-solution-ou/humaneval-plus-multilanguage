package solution

// GetPositive returns only the positive numbers in l, in their original order.
//
// Examples:
//
//	GetPositive([]float64{-1, 2, -4, 5, 6}) // []float64{2, 5, 6}
//	GetPositive([]float64{5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10}) // []float64{5, 3, 2, 3, 9, 123, 1}
func GetPositive(l []float64) []float64 {
	result := make([]float64, 0, len(l))
	for _, x := range l {
		if x > 0 {
			result = append(result, x)
		}
	}
	return result
}
