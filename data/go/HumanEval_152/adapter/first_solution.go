package solution

// Compare determines how far off a person's guesses were from the actual
// results of a number of matches.
//
// I think we all remember that feeling when the result of some long-awaited
// event is finally known. The feelings and thoughts you have at that moment
// are definitely worth noting down and comparing.
//
// The slices game (the scores) and guess (the guesses) have equal length, and
// each index represents a match. Compare returns a slice of the same length
// denoting how far off each guess was: the value is 0 if the guess was correct,
// and otherwise it is the absolute difference between the guess and the score.
//
// Examples:
//
//	Compare([]int{1, 2, 3, 4, 5, 1}, []int{1, 2, 3, 4, 2, -2}) // returns []int{0, 0, 0, 0, 3, 3}
//	Compare([]int{0, 5, 0, 0, 0, 4}, []int{4, 1, 1, 0, 0, -2}) // returns []int{4, 4, 1, 0, 0, 6}
func Compare(game, guess []int) []int {
	diffs := make([]int, len(game))
	for i, score := range game {
		diffs[i] = abs(score - guess[i])
	}
	return diffs
}

// abs returns the absolute value of n.
func abs(n int) int {
	if n < 0 {
		return -n
	}
	return n
}
