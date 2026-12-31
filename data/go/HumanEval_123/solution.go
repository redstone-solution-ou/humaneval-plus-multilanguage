package solution

import (
	"math/big"
	"slices"
)

// GetOddCollatz returns the odd numbers in the Collatz sequence of the
// positive integer n, sorted in increasing order. It does not modify n.
//
// The Collatz conjecture is a conjecture in mathematics that concerns a
// sequence defined as follows: start with any positive integer n. Then each
// term is obtained from the previous term as follows: if the previous term is
// even, the next term is one half of the previous term. If the previous term
// is odd, the next term is 3 times the previous term plus 1. The conjecture is
// that no matter what value of n, the sequence will always reach 1.
//
// The sequence ends when it reaches 1, so the Collatz sequence of 1 is [1].
//
// For example:
//
//	GetOddCollatz(big.NewInt(5)) // returns [1 5]
//
// The Collatz sequence for 5 is [5 16 8 4 2 1], so the odd numbers are only 1
// and 5.
func GetOddCollatz(n *big.Int) []*big.Int {
	one := big.NewInt(1)
	three := big.NewInt(3)
	odds := []*big.Int{one}
	cur := new(big.Int).Set(n)
	for cur.Cmp(one) > 0 {
		if cur.Bit(0) == 1 {
			odds = append(odds, new(big.Int).Set(cur))
			cur.Mul(cur, three)
			cur.Add(cur, one)
		} else {
			cur.Rsh(cur, 1)
		}
	}
	slices.SortFunc(odds, (*big.Int).Cmp)
	return odds
}
