import kotlin.math.abs

/**
 * From a supplied list of [numbers] (of length at least two), selects and returns the two that are
 * the closest to each other, in order (smaller number, larger number).
 *
 * Examples:
 * ```
 * findClosestElements(listOf(1.0, 2.0, 3.0, 4.0, 5.0, 2.2)) // (2.0, 2.2)
 * findClosestElements(listOf(1.0, 2.0, 3.0, 4.0, 5.0, 2.0)) // (2.0, 2.0)
 * ```
 */
fun findClosestElements(numbers: List<Double>): Pair<Double, Double> {
    require(numbers.size >= 2) { "numbers must hold at least two elements" }
    var closest = orderedPair(numbers[0], numbers[1])
    var distance = abs(numbers[0] - numbers[1])
    for (i in numbers.indices) {
        for (j in i + 1 until numbers.size) {
            val newDistance = abs(numbers[i] - numbers[j])
            if (newDistance < distance) {
                distance = newDistance
                closest = orderedPair(numbers[i], numbers[j])
            }
        }
    }
    return closest
}

private fun orderedPair(a: Double, b: Double): Pair<Double, Double> =
    if (a <= b) Pair(a, b) else Pair(b, a)
