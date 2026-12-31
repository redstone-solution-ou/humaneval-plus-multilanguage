/**
 * Applies a linear transform to the given list of numbers (of at least two elements),
 * such that the smallest number becomes 0 and the largest becomes 1.
 *
 * ```
 * rescaleToUnit(listOf(1.0, 2.0, 3.0, 4.0, 5.0)) // [0.0, 0.25, 0.5, 0.75, 1.0]
 * ```
 */
fun rescaleToUnit(numbers: List<Double>): List<Double> {
    val min = numbers.min()
    val max = numbers.max()
    return numbers.map { (it - min) / (max - min) }
}
