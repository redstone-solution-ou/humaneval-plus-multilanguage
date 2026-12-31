package solution

// RoundedAvg computes the average of the integers from n through m (including
// n and m), rounds it to the nearest integer, and returns that integer in
// binary, with the prefix "0b". An average halfway between two integers is
// rounded to the even one.
//
// Both n and m are positive. If n is greater than m, there is no average and
// RoundedAvg returns "", false. Otherwise the second result is true.
//
// Examples:
//
//	RoundedAvg(1, 5)   // "0b11", true
//	RoundedAvg(7, 5)   // "", false
//	RoundedAvg(10, 20) // "0b1111", true
//	RoundedAvg(20, 33) // "0b11010", true
func RoundedAvg(n, m int) (string, bool) {
	panic("not implemented")
}
