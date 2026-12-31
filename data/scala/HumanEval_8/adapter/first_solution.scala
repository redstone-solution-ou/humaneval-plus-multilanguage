object Solution {

  /** Returns a tuple consisting of the sum and the product of all the integers in a list.
    *
    * The sum of an empty list is 0 and the product of an empty list is 1.
    *
    * {{{
    * sumProduct(List())           // (0L, 1L)
    * sumProduct(List(1, 2, 3, 4)) // (10L, 24L)
    * }}}
    *
    * @param numbers the integers to add and to multiply
    * @return the sum and the product, in this order
    */
  def sumProduct(numbers: List[Long]): (Long, Long) =
    (numbers.sum, numbers.product)
}
