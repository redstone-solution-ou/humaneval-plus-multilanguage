import java.math.BigInteger

/**
 * The Fib4 number sequence is a sequence similar to the Fibonacci sequence that is defined as follows:
 *
 * - `fib4(0) = 0`
 * - `fib4(1) = 0`
 * - `fib4(2) = 2`
 * - `fib4(3) = 0`
 * - `fib4(n) = fib4(n - 1) + fib4(n - 2) + fib4(n - 3) + fib4(n - 4)`
 *
 * Write a function to efficiently compute the [n]-th element of the Fib4 number sequence.
 * Do not use recursion.
 *
 * The result can exceed the range of `Long`, so it is a [BigInteger].
 *
 * Examples:
 * ```
 * fib4(5) // 4
 * fib4(6) // 8
 * fib4(7) // 14
 * ```
 */
fun fib4(n: Long): BigInteger {
    var a = BigInteger.ZERO
    var b = BigInteger.ZERO
    var c = BigInteger.TWO
    var d = BigInteger.ZERO
    for (i in 0L until n) {
        val next = a + b + c + d
        a = b
        b = c
        c = d
        d = next
    }
    return a
}
