package solution

// Eat plans the meals of a hungry rabbit that has already eaten number carrots
// but still needs to eat need more carrots to complete the day's meals, with
// remaining carrots left in stock.
//
// It returns the total number of carrots eaten after the meals, and the number
// of carrots left in stock after the meals. If there are not enough remaining
// carrots, the rabbit eats all of them, but is still hungry.
//
// Examples:
//
//	Eat(5, 6, 10)  // returns 11, 4
//	Eat(4, 8, 9)   // returns 12, 1
//	Eat(1, 10, 10) // returns 11, 0
//	Eat(2, 11, 5)  // returns 7, 0
//
// Parameters:
//   - number: the number of carrots already eaten
//   - need: the number of carrots that the rabbit still needs to eat
//   - remaining: the number of carrots that remain in stock
//
// Constraints:
//   - 0 <= number <= 1000
//   - 0 <= need <= 1000
//   - 0 <= remaining <= 1000
//
// Have fun :)
func Eat(number, need, remaining int) (total, left int) {
	eaten := min(need, remaining)
	return number + eaten, remaining - eaten
}
