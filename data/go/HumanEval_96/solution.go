package solution

// CountUpTo takes a non-negative integer n and returns a slice of all the
// prime numbers that are less than n, in ascending order. The slice is empty
// if there are no such primes.
//
// For example:
//
//	CountUpTo(5)  // []int{2, 3}
//	CountUpTo(11) // []int{2, 3, 5, 7}
//	CountUpTo(0)  // []int{}
//	CountUpTo(20) // []int{2, 3, 5, 7, 11, 13, 17, 19}
//	CountUpTo(1)  // []int{}
//	CountUpTo(18) // []int{2, 3, 5, 7, 11, 13, 17}
func CountUpTo(n int) []int {
	primes := []int{}
	if n <= 2 {
		return primes
	}
	composite := make([]bool, n)
	for i := 2; i < n; i++ {
		if composite[i] {
			continue
		}
		primes = append(primes, i)
		if i > (n-1)/i {
			continue
		}
		for j := i * i; j < n; j += i {
			composite[j] = true
		}
	}
	return primes
}
