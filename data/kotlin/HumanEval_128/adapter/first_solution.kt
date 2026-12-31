import kotlin.math.abs
import kotlin.math.sign

/**
 * Returns the sum of the magnitudes of the integers in [arr], multiplied by the product
 * of the signs of all its numbers, where each sign is represented by 1, -1 or 0.
 *
 * Returns `null` if [arr] is empty.
 *
 * Examples:
 * ```
 * prodSigns(listOf(1L, 2L, 2L, -4L)) == -9L
 * prodSigns(listOf(0L, 1L)) == 0L
 * prodSigns(emptyList()) == null
 * ```
 */
fun prodSigns(arr: List<Long>): Long? {
    if (arr.isEmpty()) return null
    val signProduct = arr.fold(1) { product, value -> product * value.sign }
    return signProduct * arr.sumOf { abs(it) }
}
