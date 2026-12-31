package solution

import "math/big"

// DoAlgebra builds an algebraic expression from the given operators and
// operands, and returns the value of that expression. The operator
// operators[i] stands between operands[i] and operands[i+1].
//
// The basic algebra operations are:
//
//	Addition       ( + )
//	Subtraction    ( - )
//	Multiplication ( * )
//	Floor division ( // )
//	Exponentiation ( ** )
//
// The usual precedence rules apply: ** binds tightest and is
// right-associative, then come * and //, then + and -, which are all
// left-associative.
//
// The result can be arbitrarily large, so it is returned as a *big.Int.
//
// Example:
//
//	operators := []string{"+", "*", "-"}
//	operands := []int{2, 3, 4, 5}
//	DoAlgebra(operators, operands) // 2 + 3 * 4 - 5 = 9
//
// Notes:
//   - The length of operators is equal to the length of operands minus one.
//   - operands is a slice of non-negative integers.
//   - operators has at least one element, and operands has at least two.
func DoAlgebra(operators []string, operands []int) *big.Int {
	values := make([]*big.Int, len(operands))
	for i, x := range operands {
		values[i] = big.NewInt(int64(x))
	}

	// Fold the powers from right to left. Each power is stored at the
	// position of its base.
	for i := len(operators) - 1; i >= 0; i-- {
		if operators[i] == "**" {
			values[i] = new(big.Int).Exp(values[i], values[i+1], nil)
		}
	}

	result := new(big.Int)
	term := values[0]
	negative := false
	flush := func() {
		if negative {
			result.Sub(result, term)
		} else {
			result.Add(result, term)
		}
	}

	for i, op := range operators {
		x := values[i+1]
		switch op {
		case "*":
			term.Mul(term, x)
		case "//":
			// Both values are non-negative, so Div is the floor division.
			term.Div(term, x)
		case "+", "-":
			flush()
			term = x
			negative = op == "-"
		}
	}
	flush()
	return result
}
