package solution

// CountUpper returns the number of uppercase vowels (A, E, I, O, U) at even
// indices of s. Indices start at 0 and count characters (runes), not bytes.
//
// For example:
//
//	CountUpper("aBCdEf") returns 1
//	CountUpper("abcdefg") returns 0
//	CountUpper("dBBE") returns 0
func CountUpper(s string) int {
	count := 0
	even := true
	for _, r := range s {
		if even {
			switch r {
			case 'A', 'E', 'I', 'O', 'U':
				count++
			}
		}
		even = !even
	}
	return count
}
