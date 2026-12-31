/**
 * Returns the number of times the digit 7 appears in the non-negative integers less than [n]
 * which are divisible by 11 or 13.
 *
 * Examples:
 * ```
 * fizzBuzz(50L) == 0L
 * fizzBuzz(78L) == 2L
 * fizzBuzz(79L) == 3L
 * ```
 */
fun fizzBuzz(n: Long): Long {
    var count = 0L
    for (i in 0L until n) {
        if (i % 11L == 0L || i % 13L == 0L) {
            count += countSevens(i)
        }
    }
    return count
}

private fun countSevens(value: Long): Long {
    var rest = value
    var sevens = 0L
    while (rest > 0L) {
        if (rest % 10L == 7L) sevens++
        rest /= 10L
    }
    return sevens
}
