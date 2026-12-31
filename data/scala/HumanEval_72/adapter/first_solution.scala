object Solution {

  /** Determines whether the object `q` will fly.
    *
    * The object `q` will fly if it is balanced (it is a palindromic list) and the sum of its
    * elements is less than or equal to the maximum possible weight `w`.
    *
    * Examples:
    * {{{
    * willItFly(List(1, 2), 5) // false
    * // 1 + 2 is less than the maximum possible weight, but it's unbalanced.
    *
    * willItFly(List(3, 2, 3), 1) // false
    * // It's balanced, but 3 + 2 + 3 is more than the maximum possible weight.
    *
    * willItFly(List(3, 2, 3), 9) // true
    * // 3 + 2 + 3 is less than the maximum possible weight, and it's balanced.
    *
    * willItFly(List(3), 5) // true
    * // 3 is less than the maximum possible weight, and it's balanced.
    * }}}
    *
    * @param q the elements of the object
    * @param w the maximum possible weight
    * @return `true` if the object will fly, `false` otherwise
    */
  def willItFly(q: List[Long], w: Long): Boolean =
    q.sum <= w && q == q.reverse
}
