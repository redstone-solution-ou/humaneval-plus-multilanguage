object Solution {

  /** Finds the minimum number of elements of `arr` that need to be changed to
    * make the sequence palindromic. A palindromic sequence reads the same
    * backwards and forwards. In one change, you can change one element to any
    * other element.
    *
    * For example:
    * {{{
    * smallestChange(Seq(1, 2, 3, 5, 4, 7, 9, 6)) == 4
    * smallestChange(Seq(1, 2, 3, 4, 3, 2, 2)) == 1
    * smallestChange(Seq(1, 2, 3, 2, 1)) == 0
    * }}}
    *
    * @param arr the sequence of integers
    * @return the minimum number of changes
    */
  def smallestChange(arr: Seq[Long]): Long =
    arr
      .zip(arr.reverse)
      .take(arr.length / 2)
      .count((a, b) => a != b)
      .toLong
}
