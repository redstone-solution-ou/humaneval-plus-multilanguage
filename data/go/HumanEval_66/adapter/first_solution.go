package solution

import "unicode"

// DigitSum returns the sum of the character codes (ASCII codes) of only the
// uppercase characters in s.
//
// Examples:
//
//	DigitSum("") => 0
//	DigitSum("abAB") => 131
//	DigitSum("abcCd") => 67
//	DigitSum("helloE") => 69
//	DigitSum("woArBld") => 131
//	DigitSum("aAaaaXa") => 153
func DigitSum(s string) int {
	sum := 0
	for _, r := range s {
		if unicode.IsUpper(r) {
			sum += int(r)
		}
	}
	return sum
}
