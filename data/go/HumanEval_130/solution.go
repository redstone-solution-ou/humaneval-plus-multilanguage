package solution

// Tri returns the first n + 1 numbers of the Tribonacci sequence, from tri(0)
// to tri(n), for a non-negative integer n.
//
// Everyone knows the Fibonacci sequence, it was studied deeply by
// mathematicians in the last couple of centuries. However, what people don't
// know is the Tribonacci sequence. It is defined by the recurrence:
//
//	tri(1) = 3
//	tri(n) = 1 + n/2, if n is even
//	tri(n) = tri(n-1) + tri(n-2) + tri(n+1), if n is odd
//
// For example:
//
//	tri(2) = 1 + (2 / 2) = 2
//	tri(4) = 3
//	tri(3) = tri(2) + tri(1) + tri(4)
//	       = 2 + 3 + 3 = 8
//
// Examples:
//
//	Tri(3) // returns []float64{1, 3, 2, 8}
func Tri(n int) []float64 {
	seq := make([]float64, n+1)
	for i := range seq {
		switch {
		case i%2 == 0:
			seq[i] = evenTerm(i)
		case i == 1:
			seq[i] = 3
		default:
			seq[i] = seq[i-1] + seq[i-2] + evenTerm(i+1)
		}
	}
	return seq
}

// evenTerm returns tri(i) for an even i.
func evenTerm(i int) float64 {
	return 1 + float64(i)/2
}
