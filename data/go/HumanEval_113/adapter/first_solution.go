package solution

import (
	"strconv"
	"strings"
)

// OddCount takes a slice of strings, where each string consists of only
// digits, and returns a slice of strings of the same length.
//
// Element i of the output is the sentence
// "the number of odd elements in the string i of the input."
// in which every letter 'i' is replaced by the number of odd digits in the
// i'th string of the input.
//
// Examples:
//
//	OddCount([]string{"1234567"})
//	// returns []string{"the number of odd elements 4n the str4ng 4 of the 4nput."}
//
//	OddCount([]string{"3", "11111111"})
//	// returns []string{
//	//	"the number of odd elements 1n the str1ng 1 of the 1nput.",
//	//	"the number of odd elements 8n the str8ng 8 of the 8nput.",
//	// }
func OddCount(lst []string) []string {
	const template = "the number of odd elements in the string i of the input."
	result := make([]string, 0, len(lst))
	for _, s := range lst {
		n := 0
		for _, r := range s {
			switch r {
			case '1', '3', '5', '7', '9':
				n++
			}
		}
		result = append(result, strings.ReplaceAll(template, "i", strconv.Itoa(n)))
	}
	return result
}
