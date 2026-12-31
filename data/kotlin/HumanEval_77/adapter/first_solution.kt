import java.math.BigInteger

/**
 * Returns `true` if the integer [a] is the cube of some integer, and `false` otherwise.
 *
 * Note: you may assume that the input is always valid.
 *
 * Examples:
 * ```
 * isCube(BigInteger.valueOf(1)) == true
 * isCube(BigInteger.valueOf(2)) == false
 * isCube(BigInteger.valueOf(-1)) == true
 * isCube(BigInteger.valueOf(64)) == true
 * isCube(BigInteger.valueOf(0)) == true
 * isCube(BigInteger.valueOf(180)) == false
 * ```
 */
fun isCube(a: BigInteger): Boolean {
    if (a.signum() == 0) return true
    val n = a.abs()
    return floorCubeRoot(n).pow(3) == n
}

/** Returns the largest integer whose cube is at most [n], for a positive [n], with Newton's method. */
private fun floorCubeRoot(n: BigInteger): BigInteger {
    val two = BigInteger.valueOf(2)
    val three = BigInteger.valueOf(3)
    // The start value is never below the real cube root, so the sequence decreases to the floor.
    var x = BigInteger.ONE.shiftLeft((n.bitLength() + 2) / 3)
    while (true) {
        val next = (x * two + n / (x * x)) / three
        if (next >= x) return x
        x = next
    }
}
