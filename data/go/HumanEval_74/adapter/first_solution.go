package solution

import "unicode/utf8"

// TotalMatch accepts two slices of strings and returns the slice whose strings
// have the smaller total number of characters.
//
// If the two slices have the same total number of characters, it returns lst1.
//
// A character is a Unicode code point, not a byte or a UTF-16 unit.
//
// Examples:
//
//	TotalMatch([]string{}, []string{}) // []string{}
//	TotalMatch([]string{"hi", "admin"}, []string{"hI", "Hi"}) // []string{"hI", "Hi"}
//	TotalMatch([]string{"hi", "admin"}, []string{"hi", "hi", "admin", "project"}) // []string{"hi", "admin"}
//	TotalMatch([]string{"hi", "admin"}, []string{"hI", "hi", "hi"}) // []string{"hI", "hi", "hi"}
//	TotalMatch([]string{"4"}, []string{"1", "2", "3", "4", "5"}) // []string{"4"}
func TotalMatch(lst1, lst2 []string) []string {
	if totalChars(lst1) <= totalChars(lst2) {
		return lst1
	}
	return lst2
}

// totalChars returns the total number of code points in the strings of lst.
func totalChars(lst []string) int {
	total := 0
	for _, s := range lst {
		total += utf8.RuneCountInString(s)
	}
	return total
}
