package solution

// Solve returns s with the case of each letter reversed, from lower to upper
// or vice versa. Characters that are not letters are kept as they are.
// If s contains no letters, Solve returns s reversed.
//
// A character is a Unicode code point, not a byte: s is valid UTF-8 and may
// contain non-ASCII text. Letters without case count as letters and are kept
// as they are, and so are titlecase letters such as 'ǅ'. Each letter is
// converted on its own with the full Unicode case mapping, so one letter can
// become several characters: for example, 'ß' becomes "SS".
//
// Examples:
//
//	Solve("1234") == "4321"
//	Solve("ab") == "AB"
//	Solve("#a@C") == "#A@c"
func Solve(s string) string {
	panic("not implemented")
}
