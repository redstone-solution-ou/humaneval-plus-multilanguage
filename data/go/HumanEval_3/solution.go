package solution

// BelowZero takes a list of deposit and withdrawal operations on a bank
// account that starts with a zero balance. It reports whether the balance of
// the account falls below zero at any point.
//
// Examples:
//
//	BelowZero([]int{1, 2, 3})     // false
//	BelowZero([]int{1, 2, -4, 5}) // true
func BelowZero(operations []int) bool {
	balance := 0
	for _, op := range operations {
		balance += op
		if balance < 0 {
			return true
		}
	}
	return false
}
