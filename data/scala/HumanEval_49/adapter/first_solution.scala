object Solution {

  /** Returns 2^n modulo p (be aware of numerics).
    *
    * `n` is non-negative and `p` is positive.
    *
    * {{{
    * >>> modp(3, 5)
    * 3
    * >>> modp(1101, 101)
    * 2
    * >>> modp(0, 101)
    * 1
    * >>> modp(3, 11)
    * 8
    * >>> modp(100, 101)
    * 1
    * }}}
    */
  def modp(n: Long, p: Long): Long =
    BigInt(2).modPow(BigInt(n), BigInt(p)).toLong
}
