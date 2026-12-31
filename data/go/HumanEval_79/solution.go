package solution

import "math/big"

// DecimalToBinary converts a non-negative number in decimal form to binary
// format. It returns a string in which each character represents a binary
// digit, '0' or '1'.
//
// The string has an extra couple of characters "db" at the beginning and at
// the end. The extra characters are there to help with the format.
//
// The number can be arbitrarily large, so it is given as a *big.Int, which
// must not be modified.
//
// Examples:
//
//	DecimalToBinary(big.NewInt(15)) // returns "db1111db"
//	DecimalToBinary(big.NewInt(32)) // returns "db100000db"
func DecimalToBinary(decimal *big.Int) string {
	return "db" + decimal.Text(2) + "db"
}
