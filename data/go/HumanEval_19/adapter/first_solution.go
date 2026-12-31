package solution

import (
	"slices"
	"strings"
)

// digitValues maps each number word to its value.
var digitValues = map[string]int{
	"zero":  0,
	"one":   1,
	"two":   2,
	"three": 3,
	"four":  4,
	"five":  5,
	"six":   6,
	"seven": 7,
	"eight": 8,
	"nine":  9,
}

// SortNumbers takes a space-delimited string of number words from "zero" to
// "nine" and returns the string with the words sorted from the smallest number
// to the largest.
//
// Valid words are "zero", "one", "two", "three", "four", "five", "six",
// "seven", "eight" and "nine".
//
// Example:
//
//	SortNumbers("three one five") // "one three five"
func SortNumbers(numbers string) string {
	words := strings.Fields(numbers)
	slices.SortStableFunc(words, func(a, b string) int {
		return digitValues[a] - digitValues[b]
	})
	return strings.Join(words, " ")
}
