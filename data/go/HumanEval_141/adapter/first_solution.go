package solution

import "strings"

// FileNameCheck reports whether fileName is a valid file name. It returns
// "Yes" if the name is valid, and "No" otherwise.
//
// A file name is valid if and only if all the following conditions are met:
//   - It contains at most three digits ('0'-'9').
//   - It contains exactly one dot '.'.
//   - The substring before the dot is not empty, and it starts with a letter
//     of the Latin alphabet ('a'-'z' or 'A'-'Z').
//   - The substring after the dot is one of "txt", "exe" or "dll".
//
// The name is UTF-8 text and may contain non-ASCII characters. A character is
// a Unicode code point, not a byte. Only the ASCII digits and the ASCII letters
// listed above count as digits and Latin letters.
//
// Examples:
//
//	FileNameCheck("example.txt")  // => "Yes"
//	FileNameCheck("1example.dll") // => "No" (the name should start with a Latin letter)
func FileNameCheck(fileName string) string {
	stem, ext, found := strings.Cut(fileName, ".")
	if !found || stem == "" || !isLatinLetter(stem[0]) {
		return "No"
	}

	// A second dot would be part of ext, so it is rejected here.
	switch ext {
	case "txt", "exe", "dll":
	default:
		return "No"
	}

	digits := 0
	for _, r := range fileName {
		if '0' <= r && r <= '9' {
			digits++
		}
	}
	if digits > 3 {
		return "No"
	}
	return "Yes"
}

// isLatinLetter reports whether b is an ASCII letter.
func isLatinLetter(b byte) bool {
	return 'a' <= b && b <= 'z' || 'A' <= b && b <= 'Z'
}
