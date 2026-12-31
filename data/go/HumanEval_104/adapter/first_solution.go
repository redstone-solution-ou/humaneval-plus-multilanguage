package solution

import "slices"

// UniqueDigits returns the elements of x, a slice of positive integers, that
// have no even digit. The returned slice is sorted in increasing order, and
// repeated elements are kept.
//
// For example:
//
//	UniqueDigits([]int{15, 33, 1422, 1})     // []int{1, 15, 33}
//	UniqueDigits([]int{152, 323, 1422, 10})  // []int{}
func UniqueDigits(x []int) []int {
	result := []int{}
	for _, n := range x {
		if !hasEvenDigit(n) {
			result = append(result, n)
		}
	}
	slices.Sort(result)
	return result
}

// hasEvenDigit reports whether the positive integer n has an even decimal digit.
func hasEvenDigit(n int) bool {
	for ; n > 0; n /= 10 {
		if n%2 == 0 {
			return true
		}
	}
	return false
}
