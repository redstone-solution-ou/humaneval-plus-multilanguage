/**
 * You are given two positive integers [n] and [m], and your task is to compute the
 * average of the integers from [n] through [m] (including [n] and [m]).
 *
 * Round the answer to the nearest integer (a tie goes to the even integer) and
 * convert that to binary, as a [String] with the prefix `0b`.
 * If [n] is greater than [m], return the [Long] value `-1L`.
 *
 * Examples:
 * ```
 * roundedAvg(1L, 5L) == "0b11"
 * roundedAvg(7L, 5L) == -1L
 * roundedAvg(10L, 20L) == "0b1111"
 * roundedAvg(20L, 33L) == "0b11010"
 * ```
 */
fun roundedAvg(n: Long, m: Long): Any {
    if (n > m) return -1L

    // The average of consecutive integers is the midpoint of the two ends.
    val sum = n + m
    val floor = sum / 2
    val isTie = sum % 2 != 0L
    val rounded = if (isTie && floor % 2 != 0L) floor + 1 else floor
    return "0b" + rounded.toString(2)
}
