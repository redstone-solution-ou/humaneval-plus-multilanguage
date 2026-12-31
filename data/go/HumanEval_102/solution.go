package solution

// ChooseNum takes two positive numbers x and y and returns the biggest even
// integer that is in the range [x, y] inclusive. If there is no such number,
// it returns -1.
//
// For example:
//
//	ChooseNum(12, 15) == 14
//	ChooseNum(13, 12) == -1
func ChooseNum(x, y int) int {
	if y%2 != 0 {
		y--
	}
	if y < x {
		return -1
	}
	return y
}
