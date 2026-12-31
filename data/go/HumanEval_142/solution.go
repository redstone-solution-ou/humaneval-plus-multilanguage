package solution

import "math/big"

// SumSquares takes a slice of integers and returns the sum of all its entries
// after the following transformation:
//
//   - an entry whose index is a multiple of 3 is squared;
//   - an entry whose index is a multiple of 4 and not a multiple of 3 is cubed;
//   - an entry whose index is not a multiple of 3 or 4 is left unchanged.
//
// Indexes start at 0. The squares, the cubes and the sum may overflow an int,
// so the result is a *big.Int. The input slice is not modified.
//
// Examples:
//
//	SumSquares([]int{1, 2, 3}) // 6
//	SumSquares([]int{}) // 0
//	SumSquares([]int{-1, -5, 2, -1, -5}) // -126
func SumSquares(lst []int) *big.Int {
	sum := new(big.Int)
	for i, v := range lst {
		x := big.NewInt(int64(v))
		term := new(big.Int).Set(x)
		switch {
		case i%3 == 0:
			term.Mul(term, x)
		case i%4 == 0:
			term.Mul(term, x)
			term.Mul(term, x)
		}
		sum.Add(sum, term)
	}
	return sum
}
