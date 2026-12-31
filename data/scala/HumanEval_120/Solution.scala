object Solution {

  /** Returns the `k` largest numbers of `arr`, as a list of length `k` sorted in ascending order.
    *
    * Example 1:
    * {{{
    * maximum(List(-3L, -4L, 5L), 3L) // List(-4L, -3L, 5L)
    * }}}
    *
    * Example 2:
    * {{{
    * maximum(List(4L, -4L, 4L), 2L) // List(4L, 4L)
    * }}}
    *
    * Example 3:
    * {{{
    * maximum(List(-3L, 2L, 1L, 2L, -1L, -2L, 1L), 1L) // List(2L)
    * }}}
    *
    * @note
    *   The length of `arr` is in the range [1, 1000].
    * @note
    *   The elements of `arr` are in the range [-1000, 1000].
    * @note
    *   `0 <= k <= arr.length`
    *
    * @param arr
    *   the list of integers to select from
    * @param k
    *   the number of elements to select
    * @return
    *   the `k` largest elements of `arr`, in ascending order
    */
  def maximum(arr: List[Long], k: Long): List[Long] =
    arr.sorted.takeRight(k.toInt)
}
