/**
 * Returns the [n]-th Fibonacci number.
 *
 * Examples:
 * ```
 * fib(10L) // 55L
 * fib(1L) // 1L
 * fib(8L) // 21L
 * ```
 */
fun fib(n: Long): Long {
    var current = 0L
    var next = 1L
    for (i in 0L until n) {
        val sum = current + next
        current = next
        next = sum
    }
    return current
}
