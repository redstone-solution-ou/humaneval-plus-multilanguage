package solution

// RightAngleTriangle reports whether a triangle with side lengths a, b and c
// is right-angled, that is, whether one of its angles is exactly 90 degrees.
// The sides may be given in any order, so any of them can be the hypotenuse.
// The side lengths are compared exactly, without a tolerance.
//
// Examples:
//
//	RightAngleTriangle(3, 4, 5) == true
//	RightAngleTriangle(1, 2, 3) == false
func RightAngleTriangle(a, b, c float64) bool {
	// The explicit conversions round each square to float64, which prevents
	// fused multiply-add and gives the same result on every architecture.
	a2 := float64(a * a)
	b2 := float64(b * b)
	c2 := float64(c * c)
	return a2+b2 == c2 || a2+c2 == b2 || b2+c2 == a2
}
