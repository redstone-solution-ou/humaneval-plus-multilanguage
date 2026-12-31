package solution

// CheckIfLastCharIsALetter reports whether the last character of txt is an
// alphabetical character (an English letter, a-z or A-Z) and is not a part of
// a word.
//
// Note: a "word" is a group of characters separated by a space.
//
// Examples:
//
//	CheckIfLastCharIsALetter("apple pie")   // false
//	CheckIfLastCharIsALetter("apple pi e")  // true
//	CheckIfLastCharIsALetter("apple pi e ") // false
//	CheckIfLastCharIsALetter("")            // false
func CheckIfLastCharIsALetter(txt string) bool {
	n := len(txt)
	if n == 0 || !isLetter(txt[n-1]) {
		return false
	}
	return n == 1 || txt[n-2] == ' '
}

// isLetter reports whether b is an ASCII letter.
func isLetter(b byte) bool {
	return 'a' <= b && b <= 'z' || 'A' <= b && b <= 'Z'
}
