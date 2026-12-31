package solution

// CompareOne compares two real numbers and returns the larger one, unchanged
// and in its original type. Each argument is an int, a float64, or a string
// that represents a real number. The values are compared as float64 numbers.
//
// It returns nil if the values are equal.
//
// Note: if a real number is represented as a string, the decimal separator
// may be either "." or ",".
//
// Examples:
//
//	CompareOne(1, 2.5)     // returns 2.5
//	CompareOne(1, "2,3")   // returns "2,3"
//	CompareOne("5,1", "6") // returns "6"
//	CompareOne("1", 1)     // returns nil
func CompareOne(a, b any) any {
	panic("not implemented")
}
