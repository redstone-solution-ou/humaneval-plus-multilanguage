package solution

// VowelsCount takes a string representing a word and returns the number of
// vowels in it. Vowels in this case are 'a', 'e', 'i', 'o' and 'u', in lower
// or upper case. Here, 'y' is also a vowel, but only when it is at the end of
// the given word.
//
// Example:
//
//	VowelsCount("abcde") // returns 2
//	VowelsCount("ACEDY") // returns 3
func VowelsCount(s string) int {
	count := 0
	for _, r := range s {
		switch r {
		case 'a', 'e', 'i', 'o', 'u', 'A', 'E', 'I', 'O', 'U':
			count++
		}
	}
	if n := len(s); n > 0 && (s[n-1] == 'y' || s[n-1] == 'Y') {
		count++
	}
	return count
}
