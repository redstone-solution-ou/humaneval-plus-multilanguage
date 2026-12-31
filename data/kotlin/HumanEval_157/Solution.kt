/**
 * Given the lengths of the three sides of a triangle, returns `true` if the three
 * sides form a right-angled triangle, `false` otherwise.
 *
 * A right-angled triangle is a triangle in which one angle is a right angle, or
 * 90 degrees. Any of the three sides may be the hypotenuse. The side lengths are
 * compared exactly, without a tolerance.
 *
 * Examples:
 * ```
 * isRightAngledTriangle(3.0, 4.0, 5.0) == true
 * isRightAngledTriangle(1.0, 2.0, 3.0) == false
 * ```
 */
fun isRightAngledTriangle(a: Double, b: Double, c: Double): Boolean {
    val a2 = a * a
    val b2 = b * b
    val c2 = c * c
    return a2 == b2 + c2 || b2 == a2 + c2 || c2 == a2 + b2
}
