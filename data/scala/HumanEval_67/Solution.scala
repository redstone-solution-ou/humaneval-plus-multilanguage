object Solution {

  /** Returns the number of mangoes in a basket of fruit.
    *
    * The basket contains only apples, oranges and mangoes. The string `s` states
    * the number of apples and the number of oranges in the basket, and `n` is the
    * total number of fruits in the basket.
    *
    * Examples:
    * {{{
    * fruitDistribution("5 apples and 6 oranges", 19L)    // 19 - 5 - 6 = 8L
    * fruitDistribution("0 apples and 1 oranges", 3L)     // 3 - 0 - 1 = 2L
    * fruitDistribution("2 apples and 3 oranges", 100L)   // 100 - 2 - 3 = 95L
    * fruitDistribution("100 apples and 1 oranges", 120L) // 120 - 100 - 1 = 19L
    * }}}
    *
    * @param s a description of the form "5 apples and 6 oranges"
    * @param n the total number of fruits in the basket
    * @return the number of mangoes in the basket
    */
  def fruitDistribution(s: String, n: Long): Long =
    n - "[0-9]+".r.findAllIn(s).map(_.toLong).sum
}
