package solution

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
	panic("not implemented")
}
