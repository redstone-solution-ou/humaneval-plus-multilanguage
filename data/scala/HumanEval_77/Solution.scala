import scala.annotation.tailrec

object Solution {

  /** Checks whether an integer is the cube of some integer.
    *
    * The input is always valid. It can be negative, and it can be arbitrarily large.
    *
    * Examples:
    * {{{
    * isCube(1)   // true
    * isCube(2)   // false
    * isCube(-1)  // true
    * isCube(64)  // true
    * isCube(0)   // true
    * isCube(180) // false
    * }}}
    *
    * @param a the integer to check
    * @return `true` if there is an integer `n` such that `n * n * n == a`, `false` otherwise
    */
  def isCube(a: BigInt): Boolean = {
    val n = a.abs
    val root = floorCubeRoot(n)
    root * root * root == n
  }

  /** The largest integer whose cube is at most `n`, for `n >= 0`. */
  private def floorCubeRoot(n: BigInt): BigInt = {
    // Invariant: low^3 <= n < high^3
    @tailrec
    def search(low: BigInt, high: BigInt): BigInt =
      if (high - low <= 1) low
      else {
        val mid = (low + high) / 2
        if (mid * mid * mid <= n) search(mid, high)
        else search(low, mid)
      }

    search(BigInt(0), BigInt(1) << (n.bitLength / 3 + 1))
  }
}
