package solution

import "strings"

// FixSpaces returns text with its spaces replaced as follows:
//   - each run of more than 2 consecutive spaces is replaced with a single "-";
//   - every other space is replaced with an underscore "_".
//
// Only the space character ' ' (U+0020) counts as a space. The text may contain
// non-ASCII characters: a character is a Unicode code point (a rune), not a
// byte, and all characters other than spaces are kept unchanged.
//
// Examples:
//
//	FixSpaces("Example") == "Example"
//	FixSpaces("Example 1") == "Example_1"
//	FixSpaces(" Example 2") == "_Example_2"
//	FixSpaces(" Example   3") == "_Example-3"
func FixSpaces(text string) string {
	var sb strings.Builder
	sb.Grow(len(text))
	spaces := 0
	flush := func() {
		if spaces > 2 {
			sb.WriteByte('-')
		} else {
			for range spaces {
				sb.WriteByte('_')
			}
		}
		spaces = 0
	}
	// A space is a single byte in UTF-8 and never occurs inside the encoding
	// of another character, so the text can be copied byte by byte.
	for i := 0; i < len(text); i++ {
		if text[i] == ' ' {
			spaces++
			continue
		}
		flush()
		sb.WriteByte(text[i])
	}
	flush()
	return sb.String()
}
