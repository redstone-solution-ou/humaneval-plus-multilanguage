object Solution {

  /** Returns the sum of all the odd elements at even positions (0-based indices) of a
    * non-empty list of integers.
    *
    * {{{
    * solution(List(5L, 8L, 7L, 1L))        // 12
    * solution(List(3L, 3L, 3L, 3L, 3L))    // 9
    * solution(List(30L, 13L, 24L, 321L))   // 0
    * }}}
    */
  def solution(lst: List[Long]): Long =
    lst.zipWithIndex.collect { case (x, i) if i % 2 == 0 && x % 2 != 0 => x }.sum
}
