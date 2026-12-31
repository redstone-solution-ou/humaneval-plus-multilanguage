package solution

import "strings"

// Histogram takes a string of space-separated lowercase letters and returns a
// map from the most repeated letter to its number of occurrences.
// If several letters share the highest count, all of them are returned.
// If the string has no letters, the map is empty.
//
// The letters are not limited to ASCII: a letter is a Unicode code point, not
// a byte. Each key of the map is a string that holds one letter.
//
// Examples:
//
//	Histogram("a b c")     // map[string]int{"a": 1, "b": 1, "c": 1}
//	Histogram("a b b a")   // map[string]int{"a": 2, "b": 2}
//	Histogram("a b c a b") // map[string]int{"a": 2, "b": 2}
//	Histogram("b b b b a") // map[string]int{"b": 4}
//	Histogram("")          // map[string]int{}
func Histogram(test string) map[string]int {
	counts := make(map[string]int)
	most := 0
	for _, letter := range strings.Split(test, " ") {
		if letter == "" {
			continue
		}
		counts[letter]++
		most = max(most, counts[letter])
	}

	result := make(map[string]int)
	for letter, n := range counts {
		if n == most {
			result[letter] = n
		}
	}
	return result
}
