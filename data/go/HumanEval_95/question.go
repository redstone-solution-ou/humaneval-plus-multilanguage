package solution

// CheckDictCase reports whether all keys of dict are in lower case or all keys
// of dict are in upper case. It returns false if dict is empty.
//
// A key is in lower case if it has at least one letter and all its letters are
// lower case, and it is in upper case if it has at least one letter and all its
// letters are upper case. Other characters, such as digits and underscores, are
// ignored. The values of dict do not matter.
//
// Examples:
//
//	CheckDictCase(map[string]any{"a": "apple", "b": "banana"}) // true
//	CheckDictCase(map[string]any{"a": "apple", "A": "banana", "B": "banana"}) // false
//	CheckDictCase(map[string]any{"a": "apple", "8": "banana"}) // false
//	CheckDictCase(map[string]any{"Name": "John", "Age": "36", "City": "Houston"}) // false
//	CheckDictCase(map[string]any{"STATE": "NC", "ZIP": "12345"}) // true
func CheckDictCase(dict map[string]any) bool {
	panic("not implemented")
}
