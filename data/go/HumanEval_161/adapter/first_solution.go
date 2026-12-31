package solution

import (
	"slices"
	"strings"
	"unicode"
)

// specialCase holds the letters whose reversed case is more than one
// code point, which the unicode package does not map.
var specialCase = map[rune]string{
	'\u0130': "i\u0307",
	'\u00DF': "SS",
	'\u0149': "\u02BCN",
	'\u01F0': "J\u030C",
	'\u0390': "\u0399\u0308\u0301",
	'\u03B0': "\u03A5\u0308\u0301",
	'\u0587': "\u0535\u0552",
	'\u1E96': "H\u0331",
	'\u1E97': "T\u0308",
	'\u1E98': "W\u030A",
	'\u1E99': "Y\u030A",
	'\u1E9A': "A\u02BE",
	'\u1F50': "\u03A5\u0313",
	'\u1F52': "\u03A5\u0313\u0300",
	'\u1F54': "\u03A5\u0313\u0301",
	'\u1F56': "\u03A5\u0313\u0342",
	'\u1FB2': "\u1FBA\u0399",
	'\u1FB3': "\u0391\u0399",
	'\u1FB4': "\u0386\u0399",
	'\u1FB6': "\u0391\u0342",
	'\u1FB7': "\u0391\u0342\u0399",
	'\u1FC2': "\u1FCA\u0399",
	'\u1FC3': "\u0397\u0399",
	'\u1FC4': "\u0389\u0399",
	'\u1FC6': "\u0397\u0342",
	'\u1FC7': "\u0397\u0342\u0399",
	'\u1FD2': "\u0399\u0308\u0300",
	'\u1FD3': "\u0399\u0308\u0301",
	'\u1FD6': "\u0399\u0342",
	'\u1FD7': "\u0399\u0308\u0342",
	'\u1FE2': "\u03A5\u0308\u0300",
	'\u1FE3': "\u03A5\u0308\u0301",
	'\u1FE4': "\u03A1\u0313",
	'\u1FE6': "\u03A5\u0342",
	'\u1FE7': "\u03A5\u0308\u0342",
	'\u1FF2': "\u1FFA\u0399",
	'\u1FF3': "\u03A9\u0399",
	'\u1FF4': "\u038F\u0399",
	'\u1FF6': "\u03A9\u0342",
	'\u1FF7': "\u03A9\u0342\u0399",
	'\uFB00': "FF",
	'\uFB01': "FI",
	'\uFB02': "FL",
	'\uFB03': "FFI",
	'\uFB04': "FFL",
	'\uFB05': "ST",
	'\uFB06': "ST",
	'\uFB13': "\u0544\u0546",
	'\uFB14': "\u0544\u0535",
	'\uFB15': "\u0544\u053B",
	'\uFB16': "\u054E\u0546",
	'\uFB17': "\u0544\u053D",
}

// swapCase returns the letter r with its case reversed.
func swapCase(r rune) string {
	if m, ok := specialCase[r]; ok {
		return m
	}
	switch {
	// Greek small letters with iota subscript.
	case r >= 0x1F80 && r <= 0x1F87:
		return string([]rune{r - 0x1F80 + 0x1F08, 0x0399})
	case r >= 0x1F90 && r <= 0x1F97:
		return string([]rune{r - 0x1F90 + 0x1F28, 0x0399})
	case r >= 0x1FA0 && r <= 0x1FA7:
		return string([]rune{r - 0x1FA0 + 0x1F68, 0x0399})
	case unicode.IsUpper(r):
		return string(unicode.ToLower(r))
	case unicode.IsLower(r):
		return string(unicode.ToUpper(r))
	}
	return string(r)
}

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
	if !strings.ContainsFunc(s, unicode.IsLetter) {
		runes := []rune(s)
		slices.Reverse(runes)
		return string(runes)
	}
	var b strings.Builder
	for _, r := range s {
		if unicode.IsLetter(r) {
			b.WriteString(swapCase(r))
		} else {
			b.WriteRune(r)
		}
	}
	return b.String()
}
