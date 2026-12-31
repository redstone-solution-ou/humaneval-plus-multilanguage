package solution

import (
	"math"
	"strconv"
)

// TriangleArea returns the area of the triangle whose sides have lengths a, b
// and c, rounded to 2 decimal places. If the three sides do not form a valid
// triangle, it returns -1.
//
// Three sides make a valid triangle when the sum of any two sides is greater
// than the third side.
//
// Examples:
//
//	TriangleArea(3, 4, 5) == 6.00
//	TriangleArea(1, 2, 10) == -1
func TriangleArea(a, b, c float64) float64 {
	if a+b <= c || a+c <= b || b+c <= a {
		return -1
	}
	// Heron's formula.
	s := (a + b + c) / 2
	return round2(math.Sqrt(s * (s - a) * (s - b) * (s - c)))
}

// round2 rounds x to 2 decimal places, based on the exact decimal value of x.
func round2(x float64) float64 {
	r, err := strconv.ParseFloat(strconv.FormatFloat(x, 'f', 2, 64), 64)
	if err != nil {
		return x
	}
	return r
}
