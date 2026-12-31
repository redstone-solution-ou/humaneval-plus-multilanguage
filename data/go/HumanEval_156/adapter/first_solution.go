package solution

import "strings"

// romanNumerals lists the values of the Roman symbols, including the
// subtractive pairs, in descending order.
var romanNumerals = []struct {
	value  int
	symbol string
}{
	{1000, "m"},
	{900, "cm"},
	{500, "d"},
	{400, "cd"},
	{100, "c"},
	{90, "xc"},
	{50, "l"},
	{40, "xl"},
	{10, "x"},
	{9, "ix"},
	{5, "v"},
	{4, "iv"},
	{1, "i"},
}

// IntToMiniRoman returns the Roman numeral equivalent of the positive integer
// number, in lowercase.
//
// Restrictions: 1 <= number <= 1000
//
// Examples:
//
//	IntToMiniRoman(19)  // "xix"
//	IntToMiniRoman(152) // "clii"
//	IntToMiniRoman(426) // "cdxxvi"
func IntToMiniRoman(number int) string {
	var sb strings.Builder
	for _, n := range romanNumerals {
		for number >= n.value {
			sb.WriteString(n.symbol)
			number -= n.value
		}
	}
	return sb.String()
}
