package solution

// ProdSigns returns the sum of the magnitudes of the integers in arr,
// multiplied by the product of the signs of all the integers in arr. The sign
// of an integer is 1, -1 or 0.
//
// The boolean result reports whether arr has any elements: for an empty arr,
// ProdSigns returns 0, false.
//
// Examples:
//
//	ProdSigns([]int{1, 2, 2, -4}) // -9, true
//	ProdSigns([]int{0, 1})        // 0, true
//	ProdSigns([]int{})            // 0, false
func ProdSigns(arr []int) (result int, ok bool) {
	if len(arr) == 0 {
		return 0, false
	}
	sum, sign := 0, 1
	for _, x := range arr {
		switch {
		case x == 0:
			return 0, true
		case x < 0:
			sign = -sign
			sum -= x
		default:
			sum += x
		}
	}
	return sign * sum, true
}
