package solution

// HexKey receives a hexadecimal number as a string and returns the number of
// its hexadecimal digits that are primes (a prime number, or a prime, is a
// natural number greater than 1 that is not a product of two smaller natural
// numbers).
//
// Hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F.
// Prime numbers are 2, 3, 5, 7, 11, 13, 17, ...
// So the digits to count are: 2, 3, 5, 7, B (= decimal 11), D (= decimal 13).
//
// You may assume that the input is always correct or the empty string, and
// that the symbols A, B, C, D, E, F are always uppercase.
//
// Examples:
//
//	HexKey("AB") // returns 1
//	HexKey("1077E") // returns 2
//	HexKey("ABED1A33") // returns 4
//	HexKey("123456789ABCDEF0") // returns 6
//	HexKey("2020") // returns 2
func HexKey(num string) int {
	count := 0
	for _, digit := range num {
		switch digit {
		case '2', '3', '5', '7', 'B', 'D':
			count++
		}
	}
	return count
}
