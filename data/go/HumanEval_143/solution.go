package solution

import "strings"

// WordsInSentence takes a sentence made of words separated by a space and
// returns a string that contains the words of the original sentence whose
// lengths are prime numbers, separated by a space. The words in the new string
// are in the same order as in the original one.
//
// Example 1:
//
//	WordsInSentence("This is a test") // returns "is"
//
// Example 2:
//
//	WordsInSentence("lets go for swimming") // returns "go for"
//
// Constraints:
//   - 1 <= len(sentence) <= 100
//   - the words of sentence contain only letters
func WordsInSentence(sentence string) string {
	var words []string
	for _, word := range strings.Fields(sentence) {
		if isPrime(len(word)) {
			words = append(words, word)
		}
	}
	return strings.Join(words, " ")
}

// isPrime reports whether n is a prime number.
func isPrime(n int) bool {
	if n < 2 {
		return false
	}
	for d := 2; d*d <= n; d++ {
		if n%d == 0 {
			return false
		}
	}
	return true
}
