package solution

import "strings"

// EncodeShift returns s encoded by shifting every character by 5 in the
// alphabet.
//
// A character is a Unicode code point (a rune), not a byte. The offset of each
// character from 'a' is increased by 5 and reduced modulo 26 to a value in
// [0, 26), so every character of the result is in 'a'..'z'.
func EncodeShift(s string) string {
	var sb strings.Builder
	for _, r := range s {
		sb.WriteRune(((r-'a'+5)%26+26)%26 + 'a')
	}
	return sb.String()
}

// DecodeShift takes a string encoded with EncodeShift and returns the decoded
// string.
//
// A character is a Unicode code point (a rune), not a byte or a UTF-16 unit.
// The input may contain characters outside 'a'..'z', including non-ASCII ones.
// They follow the same rule as the letters: the offset of the code point from
// 'a' is decreased by 5 and reduced modulo 26 to a value in [0, 26), so each
// character of the input gives exactly one letter in 'a'..'z'.
func DecodeShift(s string) string {
	var sb strings.Builder
	for _, r := range s {
		sb.WriteRune(((r-'a'-5)%26+26)%26 + 'a')
	}
	return sb.String()
}
