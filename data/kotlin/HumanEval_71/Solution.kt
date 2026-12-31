import java.math.BigDecimal
import java.math.RoundingMode
import kotlin.math.sqrt

/**
 * Given the lengths of the three sides of a triangle, returns the area of the
 * triangle rounded to 2 decimal places if the three sides form a valid triangle.
 * Otherwise returns `-1.0`.
 *
 * Three sides make a valid triangle when the sum of any two sides is greater
 * than the third side.
 *
 * Examples:
 * ```
 * triangleArea(3.0, 4.0, 5.0) == 6.0
 * triangleArea(1.0, 2.0, 10.0) == -1.0
 * ```
 */
fun triangleArea(a: Double, b: Double, c: Double): Double {
    if (a + b <= c || a + c <= b || b + c <= a) return -1.0
    val s = (a + b + c) / 2.0
    val area = sqrt(s * (s - a) * (s - b) * (s - c))
    return roundToCents(area)
}

/** Rounds the exact value of [x] to 2 decimal places. */
private fun roundToCents(x: Double): Double =
    BigDecimal(x).setScale(2, RoundingMode.HALF_EVEN).toDouble()
