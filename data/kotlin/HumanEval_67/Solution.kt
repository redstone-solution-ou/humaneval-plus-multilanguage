/**
 * Returns the number of mangoes in a basket that contains only apples, oranges and mangoes.
 *
 * The string [s] gives the number of apples and the number of oranges in the basket,
 * in the form `"<apples> apples and <oranges> oranges"`, and [n] is the total number of
 * fruits in the basket.
 *
 * Examples:
 * ```
 * fruitDistribution("5 apples and 6 oranges", 19L)    // 19 - 5 - 6 = 8
 * fruitDistribution("0 apples and 1 oranges", 3L)     // 3 - 0 - 1 = 2
 * fruitDistribution("2 apples and 3 oranges", 100L)   // 100 - 2 - 3 = 95
 * fruitDistribution("100 apples and 1 oranges", 120L) // 120 - 100 - 1 = 19
 * ```
 */
fun fruitDistribution(s: String, n: Long): Long {
    val applesAndOranges = Regex("[0-9]+").findAll(s).sumOf { it.value.toLong() }
    return n - applesAndOranges
}
