object Solution {

  /** Converts a non-negative number in decimal form to binary format.
    *
    * The result is a string in which each character represents a binary digit,
    * so each of these characters is '0' or '1'.
    *
    * There is an extra pair of characters "db" at the beginning and at the end
    * of the string. The extra characters are there to help with the format.
    *
    * Examples:
    * {{{
    * decimalToBinary(BigInt(15)) // returns "db1111db"
    * decimalToBinary(BigInt(32)) // returns "db100000db"
    * }}}
    */
  def decimalToBinary(decimal: BigInt): String =
    s"db${decimal.toString(2)}db"
}
