package solution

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
	panic("not implemented")
}
