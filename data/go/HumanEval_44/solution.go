package solution

// ChangeBase converts the non-negative integer x to the given numerical base
// and returns the string representation of the result.
// The base is at least 2 and less than 10.
//
// Examples:
//
//	ChangeBase(8, 3) // "22"
//	ChangeBase(8, 2) // "1000"
//	ChangeBase(7, 2) // "111"
func ChangeBase(x, base int) string {
	if x == 0 {
		return "0"
	}
	var buf [64]byte
	i := len(buf)
	for x > 0 {
		i--
		buf[i] = byte('0' + x%base)
		x /= base
	}
	return string(buf[i:])
}
