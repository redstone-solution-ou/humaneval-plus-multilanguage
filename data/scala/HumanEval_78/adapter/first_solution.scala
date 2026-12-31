object Solution {

  private val primeDigits: Set[Char] = Set('2', '3', '5', '7', 'B', 'D')

  /** Counts the hexadecimal digits of a hexadecimal number that are primes.
    *
    * The number is given as a string. A prime number (or a prime) is a natural
    * number greater than 1 that is not a product of two smaller natural numbers.
    *
    * Hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F.
    * Prime numbers are 2, 3, 5, 7, 11, 13, 17, ...
    * So the digits to count are: 2, 3, 5, 7, B (= decimal 11), D (= decimal 13).
    *
    * Note: you may assume that the input is always a correct hexadecimal number
    * or the empty string, and that the symbols A, B, C, D, E, F are always
    * uppercase.
    *
    * Examples:
    * {{{
    * hexKey("AB")               // 1
    * hexKey("1077E")            // 2
    * hexKey("ABED1A33")         // 4
    * hexKey("123456789ABCDEF0") // 6
    * hexKey("2020")             // 2
    * }}}
    *
    * @param num the hexadecimal number, possibly empty
    * @return the number of prime digits in `num`
    */
  def hexKey(num: String): Long =
    num.count(primeDigits.contains).toLong
}
