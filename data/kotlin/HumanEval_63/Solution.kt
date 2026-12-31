import java.math.BigInteger

/**
 * The FibFib number sequence is a sequence similar to the Fibonacci sequence that is defined as follows:
 *
 * - `fibfib(0) == 0`
 * - `fibfib(1) == 0`
 * - `fibfib(2) == 1`
 * - `fibfib(n) == fibfib(n - 1) + fibfib(n - 2) + fibfib(n - 3)`
 *
 * Efficiently computes the [n]-th element of the FibFib number sequence, for a non-negative [n].
 * The result is a [BigInteger] because the elements quickly exceed the range of a [Long].
 *
 * Examples:
 * ```
 * fibfib(1) // 0
 * fibfib(5) // 4
 * fibfib(8) // 24
 * ```
 */
fun fibfib(n: Long): BigInteger {
    var a = BigInteger.ZERO
    var b = BigInteger.ZERO
    var c = BigInteger.ONE
    for (i in 0L until n) {
        val next = a + b + c
        a = b
        b = c
        c = next
    }
    return a
}
