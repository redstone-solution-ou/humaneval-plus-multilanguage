package solution

// EncodeCyclic returns s encoded by cycling groups of three characters
// (runes): each full group is rotated left by one position. A final group of
// fewer than three characters is left unchanged.
func EncodeCyclic(s string) string {
	r := []rune(s)
	for i := 0; i+3 <= len(r); i += 3 {
		r[i], r[i+1], r[i+2] = r[i+1], r[i+2], r[i]
	}
	return string(r)
}

// DecodeCyclic takes as input a string encoded with EncodeCyclic and returns
// the decoded string.
func DecodeCyclic(s string) string {
	r := []rune(s)
	for i := 0; i+3 <= len(r); i += 3 {
		r[i], r[i+1], r[i+2] = r[i+2], r[i], r[i+1]
	}
	return string(r)
}
