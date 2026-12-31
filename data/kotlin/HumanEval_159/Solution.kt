/**
 * You're a hungry rabbit, and you have already eaten a certain number of carrots,
 * but now you need to eat more carrots to complete the day's meals.
 *
 * Returns a list of two elements: the total number of carrots eaten after your meals,
 * followed by the number of carrots left after your meals.
 *
 * If there are not enough remaining carrots, you will eat all the remaining carrots,
 * but will still be hungry.
 *
 * Examples:
 * ```
 * eat(5, 6, 10)  // [11, 4]
 * eat(4, 8, 9)   // [12, 1]
 * eat(1, 10, 10) // [11, 0]
 * eat(2, 11, 5)  // [7, 0]
 * ```
 *
 * Constraints:
 * - `0 <= number <= 1000`
 * - `0 <= need <= 1000`
 * - `0 <= remaining <= 1000`
 *
 * Have fun :)
 *
 * @param number the number of carrots that you have already eaten
 * @param need the number of carrots that you still need to eat
 * @param remaining the number of carrots that remain in stock
 * @return the total number of eaten carrots and the number of carrots left, in this order
 */
fun eat(number: Long, need: Long, remaining: Long): List<Long> {
    val eaten = minOf(need, remaining)
    return listOf(number + eaten, remaining - eaten)
}
