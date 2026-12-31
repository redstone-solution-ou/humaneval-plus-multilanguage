package solution

// Intersection reports whether the length of the intersection of two intervals
// is a prime number.
//
// Each interval is a pair of integers {start, end}, for example {1, 2}.
// The intervals are closed, which means that an interval {start, end} includes
// both start and end. The start of each interval is assumed to be less than or
// equal to its end.
//
// For example, the intersection of the intervals {1, 3} and {2, 4} is {2, 3}.
// Its length is 1, which is not a prime number.
//
// Intersection returns "YES" if the length of the intersection is a prime
// number, and "NO" otherwise. If the two intervals don't intersect, it returns
// "NO".
//
// Examples:
//
//	Intersection([2]int{1, 2}, [2]int{2, 3})    // "NO"
//	Intersection([2]int{-1, 1}, [2]int{0, 4})   // "NO"
//	Intersection([2]int{-3, -1}, [2]int{-5, 5}) // "YES"
func Intersection(interval1, interval2 [2]int) string {
	start := max(interval1[0], interval2[0])
	end := min(interval1[1], interval2[1])
	if isPrime(end - start) {
		return "YES"
	}
	return "NO"
}

// isPrime reports whether n is a prime number.
func isPrime(n int) bool {
	if n < 2 {
		return false
	}
	if n%2 == 0 {
		return n == 2
	}
	for d := 3; d <= n/d; d += 2 {
		if n%d == 0 {
			return false
		}
	}
	return true
}
