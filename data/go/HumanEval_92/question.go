package solution

// AnyInt takes three numbers, each of which is either an int or a float64.
// It reports whether all three numbers are integers and one of them is equal
// to the sum of the other two. It returns false in all other cases.
//
// A number is an integer only if its dynamic type is int: a float64 is never
// an integer, even if it has no fractional part (such as 3.0). The sums are
// mathematical sums, so they must not wrap around on overflow.
//
// Examples:
//
//	AnyInt(5, 2, 7)      // true
//	AnyInt(3, 2, 2)      // false
//	AnyInt(3, -2, 1)     // true
//	AnyInt(3.6, -2.2, 2) // false
func AnyInt(x, y, z any) bool {
	panic("not implemented")
}
