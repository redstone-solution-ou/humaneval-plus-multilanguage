package solution

// StringXor performs a binary XOR on a and b, two strings of equal length
// that consist only of the characters '0' and '1', and returns the result
// as a string of the same form.
//
// Example:
//
//	StringXor("010", "110") // returns "100"
func StringXor(a, b string) string {
	n := min(len(a), len(b))
	result := make([]byte, n)
	for i := range n {
		if a[i] == b[i] {
			result[i] = '0'
		} else {
			result[i] = '1'
		}
	}
	return string(result)
}
