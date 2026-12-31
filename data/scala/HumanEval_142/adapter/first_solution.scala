object Solution {

  /** Transforms the entries of a list of integers according to their (zero-based)
    * indices and returns the sum of all the resulting entries.
    *
    *   - An entry whose index is a multiple of 3 is squared.
    *   - An entry whose index is a multiple of 4 and not a multiple of 3 is cubed.
    *   - An entry whose index is not a multiple of 3 or 4 is left unchanged.
    *
    * The result is a `BigInt`, since the squares, the cubes and their sum may not
    * fit in a `Long`.
    *
    * Examples:
    * {{{
    * sumSquares(List(1L, 2L, 3L))              // BigInt(6)
    * sumSquares(List())                        // BigInt(0)
    * sumSquares(List(-1L, -5L, 2L, -1L, -5L))  // BigInt(-126)
    * }}}
    */
  def sumSquares(lst: List[Long]): BigInt =
    lst.zipWithIndex.foldLeft(BigInt(0)) { case (acc, (value, index)) =>
      acc + transform(BigInt(value), index)
    }

  private def transform(value: BigInt, index: Int): BigInt =
    if (index % 3 == 0) value * value
    else if (index % 4 == 0) value * value * value
    else value
}
