object Solution {

  /** You're given a list of deposit and withdrawal operations on a bank account that starts with
    * zero balance. Your task is to detect if at any point the balance of the account falls below
    * zero, and at that point the method should return `true`. Otherwise it should return `false`.
    *
    * {{{
    * >>> belowZero(List(1, 2, 3))
    * false
    * >>> belowZero(List(1, 2, -4, 5))
    * true
    * }}}
    */
  def belowZero(operations: List[Long]): Boolean =
    operations.iterator.scanLeft(0L)(_ + _).exists(_ < 0L)
}
