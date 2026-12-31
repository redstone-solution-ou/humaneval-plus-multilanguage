package solution

import (
	"strings"
	"unicode"
)

// specialUpper holds the uppercase mappings that expand to several characters.
// The Greek letters U+1F80 to U+1FA7 are handled in upperFull.
var specialUpper = map[rune]string{
	0x00DF: "SS",
	0x0149: "\u02BCN",
	0x01F0: "J\u030C",
	0x0390: "\u0399\u0308\u0301",
	0x03B0: "\u03A5\u0308\u0301",
	0x0587: "\u0535\u0552",
	0x1E96: "H\u0331",
	0x1E97: "T\u0308",
	0x1E98: "W\u030A",
	0x1E99: "Y\u030A",
	0x1E9A: "A\u02BE",
	0x1F50: "\u03A5\u0313",
	0x1F52: "\u03A5\u0313\u0300",
	0x1F54: "\u03A5\u0313\u0301",
	0x1F56: "\u03A5\u0313\u0342",
	0x1FB2: "\u1FBA\u0399",
	0x1FB3: "\u0391\u0399",
	0x1FB4: "\u0386\u0399",
	0x1FB6: "\u0391\u0342",
	0x1FB7: "\u0391\u0342\u0399",
	0x1FC2: "\u1FCA\u0399",
	0x1FC3: "\u0397\u0399",
	0x1FC4: "\u0389\u0399",
	0x1FC6: "\u0397\u0342",
	0x1FC7: "\u0397\u0342\u0399",
	0x1FD2: "\u0399\u0308\u0300",
	0x1FD3: "\u0399\u0308\u0301",
	0x1FD6: "\u0399\u0342",
	0x1FD7: "\u0399\u0308\u0342",
	0x1FE2: "\u03A5\u0308\u0300",
	0x1FE3: "\u03A5\u0308\u0301",
	0x1FE4: "\u03A1\u0313",
	0x1FE6: "\u03A5\u0342",
	0x1FE7: "\u03A5\u0308\u0342",
	0x1FF2: "\u1FFA\u0399",
	0x1FF3: "\u03A9\u0399",
	0x1FF4: "\u038F\u0399",
	0x1FF6: "\u03A9\u0342",
	0x1FF7: "\u03A9\u0342\u0399",
	0xFB00: "FF",
	0xFB01: "FI",
	0xFB02: "FL",
	0xFB03: "FFI",
	0xFB04: "FFL",
	0xFB05: "ST",
	0xFB06: "ST",
	0xFB13: "\u0544\u0546",
	0xFB14: "\u0544\u0535",
	0xFB15: "\u0544\u053B",
	0xFB16: "\u054E\u0546",
	0xFB17: "\u0544\u053D",
}

// wordPunctuation holds the punctuation that is case-ignorable.
const wordPunctuation = "'.:\u00B7\u0387\u055F\u05F4\u2018\u2019\u2024\u2027" +
	"\uFE13\uFE52\uFE55\uFF07\uFF0E\uFF1A"

func isUpper(r rune) bool {
	return unicode.In(r, unicode.Lu, unicode.Other_Uppercase)
}

func isLower(r rune) bool {
	return unicode.In(r, unicode.Ll, unicode.Other_Lowercase)
}

func isCased(r rune) bool {
	return isUpper(r) || isLower(r) || unicode.Is(unicode.Lt, r)
}

func isCaseIgnorable(r rune) bool {
	return unicode.In(r, unicode.Mn, unicode.Me, unicode.Cf, unicode.Lm, unicode.Sk) ||
		strings.ContainsRune(wordPunctuation, r)
}

// isFinalSigma reports whether the capital sigma at index i ends a word.
func isFinalSigma(runes []rune, i int) bool {
	j := i - 1
	for j >= 0 && isCaseIgnorable(runes[j]) {
		j--
	}
	if j < 0 || !isCased(runes[j]) {
		return false
	}
	j = i + 1
	for j < len(runes) && isCaseIgnorable(runes[j]) {
		j++
	}
	return j == len(runes) || !isCased(runes[j])
}

// upperFull returns the full uppercase mapping of a lowercase character.
func upperFull(r rune) string {
	switch {
	case r >= 0x1F80 && r <= 0x1F87:
		return string([]rune{r - 0x1F80 + 0x1F08, 0x0399})
	case r >= 0x1F90 && r <= 0x1F97:
		return string([]rune{r - 0x1F90 + 0x1F28, 0x0399})
	case r >= 0x1FA0 && r <= 0x1FA7:
		return string([]rune{r - 0x1FA0 + 0x1F68, 0x0399})
	}
	if u, ok := specialUpper[r]; ok {
		return u
	}
	return string(unicode.ToUpper(r))
}

// FlipCase returns s with its lowercase characters converted to uppercase and
// its uppercase characters converted to lowercase. All other characters,
// including titlecase ones such as 'ǅ', are left unchanged.
//
// A character is a Unicode code point, not a byte or a UTF-16 unit. The
// conversions are the full, locale-independent Unicode case mappings, so one
// character can become several: "ß" becomes "SS", "ŉ" becomes "ʼN", and "İ"
// becomes "i" followed by U+0307. A capital sigma 'Σ' becomes 'ς' at the end of
// a word (the Unicode Final_Sigma condition, evaluated on s) and 'σ' elsewhere.
// The uppercase and lowercase characters are those with the Unicode properties
// Uppercase and Lowercase, which include characters such as 'Ⓐ' and 'ⅷ'.
//
// Example:
//
//	FlipCase("Hello") // "hELLO"
func FlipCase(s string) string {
	runes := []rune(s)
	var b strings.Builder
	b.Grow(len(s))
	for i, r := range runes {
		switch {
		case r == 0x03A3:
			if isFinalSigma(runes, i) {
				b.WriteRune(0x03C2)
			} else {
				b.WriteRune(0x03C3)
			}
		case r == 0x0130:
			b.WriteString("i\u0307")
		case isUpper(r):
			b.WriteRune(unicode.ToLower(r))
		case isLower(r):
			b.WriteString(upperFull(r))
		default:
			b.WriteRune(r)
		}
	}
	return b.String()
}
