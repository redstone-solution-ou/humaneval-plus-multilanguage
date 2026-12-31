package solution

import (
	"strconv"
	"strings"
)

// FruitDistribution returns the number of mangoes in a basket that contains
// only apples, oranges and mangoes.
//
// The string s gives the number of apples and oranges in the basket, in the
// form "5 apples and 6 oranges", and n is the total number of fruits in the
// basket.
//
// Examples:
//
//	FruitDistribution("5 apples and 6 oranges", 19)    // 19 - 5 - 6 = 8
//	FruitDistribution("0 apples and 1 oranges", 3)     // 3 - 0 - 1 = 2
//	FruitDistribution("2 apples and 3 oranges", 100)   // 100 - 2 - 3 = 95
//	FruitDistribution("100 apples and 1 oranges", 120) // 120 - 100 - 1 = 19
func FruitDistribution(s string, n int) int {
	for _, word := range strings.Fields(s) {
		if count, err := strconv.Atoi(word); err == nil {
			n -= count
		}
	}
	return n
}
