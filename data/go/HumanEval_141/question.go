package solution

// FileNameCheck reports whether fileName is a valid file name. It returns
// "Yes" if the name is valid, and "No" otherwise.
//
// A file name is valid if and only if all the following conditions are met:
//   - It contains at most three digits ('0'-'9').
//   - It contains exactly one dot '.'.
//   - The substring before the dot is not empty, and it starts with a letter
//     from the Latin alphabet ('a'-'z' or 'A'-'Z').
//   - The substring after the dot is one of "txt", "exe" or "dll".
//
// The name is UTF-8 text and may contain non-ASCII characters. A character is
// a Unicode code point, not a byte.
//
// Examples:
//
//	FileNameCheck("example.txt")  // => "Yes"
//	FileNameCheck("1example.dll") // => "No" (the name should start with a Latin alphabet letter)
func FileNameCheck(fileName string) string {
	panic("not implemented")
}
