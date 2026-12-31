import java.math.BigInteger

/**
 * Filters the given list of arbitrary values, keeping only the integers, in their original order.
 *
 * Every integer in [values] is a [BigInteger]. Values of other types, such as `null`, booleans,
 * doubles (even whole ones like `3.0`), strings, lists and maps, are dropped. Integers inside
 * nested lists or maps are not extracted.
 *
 * Examples:
 * ```
 * filterIntegers(listOf("a", 3.14, 5.toBigInteger()))
 * // [5]
 * filterIntegers(
 *     listOf(
 *         1.toBigInteger(), 2.toBigInteger(), 3.toBigInteger(),
 *         "abc", emptyMap<Any?, Any?>(), emptyList<Any?>(),
 *     )
 * )
 * // [1, 2, 3]
 * ```
 */
fun filterIntegers(values: List<Any?>): List<BigInteger> {
    return values.filterIsInstance<BigInteger>()
}
