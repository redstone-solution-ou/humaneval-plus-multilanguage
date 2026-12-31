/**
 * Returns `true` if the object [q] will fly, and `false` otherwise.
 *
 * The object [q] will fly if it is balanced (it is a palindromic list) and the sum of its
 * elements is less than or equal to the maximum possible weight [w].
 *
 * Examples:
 * ```
 * willItFly(listOf(1, 2), 5) // false
 * // 1 + 2 is less than the maximum possible weight, but it's unbalanced.
 *
 * willItFly(listOf(3, 2, 3), 1) // false
 * // It's balanced, but 3 + 2 + 3 is more than the maximum possible weight.
 *
 * willItFly(listOf(3, 2, 3), 9) // true
 * // 3 + 2 + 3 is less than the maximum possible weight, and it's balanced.
 *
 * willItFly(listOf(3), 5) // true
 * // 3 is less than the maximum possible weight, and it's balanced.
 * ```
 */
fun willItFly(q: List<Long>, w: Long): Boolean {
    return q.sum() <= w && q == q.asReversed()
}
