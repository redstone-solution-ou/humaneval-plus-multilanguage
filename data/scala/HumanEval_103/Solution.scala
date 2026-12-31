object Solution {

  /** Given two positive integers `n` and `m`, computes the average of the
    * integers from `n` through `m` (including `n` and `m`).
    *
    * Rounds the average to the nearest integer (a tie goes to the even
    * integer) and returns it as a binary string with the prefix `"0b"`.
    * If `n` is greater than `m`, returns `-1L`.
    *
    * Examples:
    * {{{
    * roundedAvg(1L, 5L)   // "0b11"
    * roundedAvg(7L, 5L)   // -1L
    * roundedAvg(10L, 20L) // "0b1111"
    * roundedAvg(20L, 33L) // "0b11010"
    * }}}
    */
  def roundedAvg(n: Long, m: Long): String | Long =
    if (n > m) -1L
    else "0b" + halfToEven(n + m).toBinaryString

  /** Half of a non-negative `sum`, with ties rounded to the even integer. */
  private def halfToEven(sum: Long): Long = {
    val floor = sum / 2
    if (sum % 2 != 0 && floor % 2 != 0) floor + 1 else floor
  }
}
