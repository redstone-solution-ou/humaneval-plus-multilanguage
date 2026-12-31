object Solution {

  /** Returns the sum of the magnitudes of the integers in `arr`, multiplied by
    * the product of the signs of all its numbers, where each sign is
    * represented by 1, -1 or 0.
    *
    * Returns `None` if `arr` is empty.
    *
    * {{{
    * prodSigns(List(1L, 2L, 2L, -4L)) == Some(-9L)
    * prodSigns(List(0L, 1L)) == Some(0L)
    * prodSigns(List()) == None
    * }}}
    */
  def prodSigns(arr: List[Long]): Option[Long] =
    if (arr.isEmpty) None
    else Some(arr.map(x => math.abs(x)).sum * arr.map(x => x.sign).product)
}
