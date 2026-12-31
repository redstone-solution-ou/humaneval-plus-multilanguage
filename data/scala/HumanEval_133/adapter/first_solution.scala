object Solution {

  /** Rounds each number in the given list up to the nearest integer (its ceiling),
    * and returns the sum of the squares of the rounded numbers.
    *
    * The sum of an empty list is 0.
    *
    * {{{
    * sumSquares(List(1.0, 2.0, 3.0))      // 14
    * sumSquares(List(1.0, 4.0, 9.0))      // 98
    * sumSquares(List(1.0, 3.0, 5.0, 7.0)) // 84
    * sumSquares(List(1.4, 4.2, 0.0))      // 29
    * sumSquares(List(-2.4, 1.0, 1.0))     // 6
    * }}}
    */
  def sumSquares(numbers: List[Double]): Long =
    numbers.map { x =>
      val rounded = math.ceil(x).toLong
      rounded * rounded
    }.sum
}
