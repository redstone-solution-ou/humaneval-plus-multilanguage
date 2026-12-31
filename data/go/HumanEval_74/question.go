package solution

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
	panic("not implemented")
}
