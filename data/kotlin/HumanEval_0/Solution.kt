/**
 * Checks whether any two numbers in the given list are closer to each other than
 * the given threshold.
 *
 * ```
 * hasCloseElements(listOf(1.0, 2.0, 3.0), 0.5) // false
 * hasCloseElements(listOf(1.0, 2.8, 3.0, 4.0, 5.0, 2.0), 0.3) // true
 * ```
 */
fun hasCloseElements(numbers: List<Double>, threshold: Double): Boolean {
    return numbers.sorted().zipWithNext().any { (a, b) -> b - a < threshold }
}
