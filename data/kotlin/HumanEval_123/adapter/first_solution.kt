import java.math.BigInteger

/**
 * Returns the odd numbers in the Collatz sequence of the positive integer [n], sorted in increasing order.
 *
 * The Collatz conjecture is a conjecture in mathematics that concerns a sequence defined as follows:
 * start with any positive integer n. Then each term is obtained from the previous term as follows:
 * if the previous term is even, the next term is one half of the previous term. If the previous term
 * is odd, the next term is 3 times the previous term plus 1. The conjecture is that no matter what
 * the value of n is, the sequence will always reach 1.
 *
 * Notes:
 * 1. The Collatz sequence for 1 is `[1]`.
 * 2. The returned list is sorted in increasing order.
 * 3. Both [n] and the terms of the sequence can exceed the range of a `Long`.
 *
 * Example:
 * ```
 * // The Collatz sequence for 5 is [5, 16, 8, 4, 2, 1], so the odd numbers are only 1 and 5.
 * getOddCollatz(5.toBigInteger()) // [1, 5]
 * ```
 */
fun getOddCollatz(n: BigInteger): List<BigInteger> {
    val three = 3.toBigInteger()
    val odds = mutableListOf(BigInteger.ONE)
    var term = n
    while (term > BigInteger.ONE) {
        if (term.testBit(0)) {
            odds.add(term)
            term = term * three + BigInteger.ONE
        } else {
            term = term.shiftRight(1)
        }
    }
    return odds.sorted()
}
