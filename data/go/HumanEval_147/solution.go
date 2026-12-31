package solution

// GetMaxTriples considers the integer sequence a of length n, where n is
// positive and a[i] = i*i - i + 1 for each i (1 ≤ i ≤ n, so indices are
// 1-based). It returns the number of triples (a[i], a[j], a[k]) with
// i < j < k for which a[i] + a[j] + a[k] is a multiple of 3.
//
// Example:
//
//	GetMaxTriples(5) // returns 1
//
// Explanation: a = [1, 3, 7, 13, 21], and the only valid triple is (1, 7, 13).
func GetMaxTriples(n int) int {
	// a[i] mod 3 is 0 when i mod 3 is 2, and 1 otherwise. A sum of three
	// such residues is a multiple of 3 only when all three are equal.
	zeros := (n + 1) / 3
	ones := n - zeros
	return choose3(zeros) + choose3(ones)
}

// choose3 returns the number of ways to choose 3 items out of m.
func choose3(m int) int {
	if m < 3 {
		return 0
	}
	return m * (m - 1) * (m - 2) / 6
}
