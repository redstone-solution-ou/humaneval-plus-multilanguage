import kotlin.math.abs

/**
 * For a given list of input [numbers], calculates the Mean Absolute Deviation
 * around the mean of this dataset.
 *
 * Mean Absolute Deviation is the average absolute difference between each
 * element and a centerpoint (the mean in this case):
 *
 * MAD = average | x - x_mean |
 *
 * Example:
 * ```
 * meanAbsoluteDeviation(listOf(1.0, 2.0, 3.0, 4.0)) // 1.0
 * ```
 */
fun meanAbsoluteDeviation(numbers: List<Double>): Double {
    val mean = numbers.sum() / numbers.size
    return numbers.sumOf { abs(it - mean) } / numbers.size
}
