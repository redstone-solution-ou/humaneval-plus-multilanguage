/**
 * Everyone knows the Fibonacci sequence, it was studied deeply by mathematicians in
 * the last couple of centuries. However, what people don't know is the Tribonacci sequence.
 *
 * The Tribonacci sequence is defined by the recurrence:
 * ```
 * tri(1) = 3
 * tri(n) = 1 + n / 2, if n is even.
 * tri(n) = tri(n - 1) + tri(n - 2) + tri(n + 1), if n is odd.
 * ```
 * For example:
 * ```
 * tri(2) = 1 + (2 / 2) = 2
 * tri(4) = 3
 * tri(3) = tri(2) + tri(1) + tri(4)
 *        = 2 + 3 + 3 = 8
 * ```
 *
 * Given a non-negative integer [n], returns a list of the first `n + 1` numbers of the
 * Tribonacci sequence, that is, the terms from index 0 to index [n].
 *
 * Examples:
 * ```
 * tri(3L) == listOf(1.0, 3.0, 2.0, 8.0)
 * ```
 */
fun tri(n: Long): List<Double> {
    val terms = mutableListOf<Double>()
    for (i in 0..n.toInt()) {
        val term = when {
            i % 2 == 0 -> evenTerm(i)
            i == 1 -> 3.0
            else -> terms[i - 1] + terms[i - 2] + evenTerm(i + 1)
        }
        terms.add(term)
    }
    return terms
}

private fun evenTerm(i: Int): Double = 1.0 + i / 2.0
