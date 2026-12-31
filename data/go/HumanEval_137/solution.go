package solution

import (
	"errors"
	"fmt"
	"strconv"
	"strings"
)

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
	x, y := toFloat(a), toFloat(b)
	if x == y {
		return nil
	}
	if x > y {
		return a
	}
	return b
}

// toFloat converts an int, a float64 or a numeric string to a float64.
func toFloat(v any) float64 {
	switch v := v.(type) {
	case int:
		return float64(v)
	case float64:
		return v
	case string:
		s := strings.TrimSpace(strings.ReplaceAll(v, ",", "."))
		f, err := strconv.ParseFloat(s, 64)
		// Out of range values are parsed as infinities, which still compare.
		if err != nil && !errors.Is(err, strconv.ErrRange) {
			panic(fmt.Sprintf("invalid number %q", v))
		}
		return f
	default:
		panic(fmt.Sprintf("unsupported type %T", v))
	}
}
