package solution

import "math"

// TruncateNumber returns the decimal part of number.
//
// A positive floating-point number can be decomposed into an integer part
// (the largest integer not greater than the number) and decimals (the
// leftover part, always smaller than 1).
//
// Example:
//
//	TruncateNumber(3.5) // returns 0.5
func TruncateNumber(number float64) float64 {
	return number - math.Floor(number)
}
