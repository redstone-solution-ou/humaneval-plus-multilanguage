import java.math.BigInteger;

public class Solution {

    /**
     * Returns {@code true} if the given integer is the cube of some integer.
     *
     * <p>Note: you may assume the input is always valid (never {@code null}).
     * The input may be negative, and it may be too large for a {@code long}.
     *
     * <p>Examples:
     * <pre>{@code
     * isCube(BigInteger.valueOf(1))   // => true
     * isCube(BigInteger.valueOf(2))   // => false
     * isCube(BigInteger.valueOf(-1))  // => true
     * isCube(BigInteger.valueOf(64))  // => true
     * isCube(BigInteger.valueOf(0))   // => true
     * isCube(BigInteger.valueOf(180)) // => false
     * }</pre>
     *
     * @param a the integer to test
     * @return {@code true} if {@code a} is a perfect cube, {@code false} otherwise
     */
    public static boolean isCube(BigInteger a) {
        // The cube of -r is -(r^3), so only the magnitude matters.
        BigInteger n = a.abs();
        BigInteger low = BigInteger.ZERO;
        BigInteger high = BigInteger.ONE.shiftLeft(n.bitLength() / 3 + 1);
        while (low.compareTo(high) <= 0) {
            BigInteger mid = low.add(high).shiftRight(1);
            int order = mid.pow(3).compareTo(n);
            if (order == 0) {
                return true;
            }
            if (order < 0) {
                low = mid.add(BigInteger.ONE);
            } else {
                high = mid.subtract(BigInteger.ONE);
            }
        }
        return false;
    }
}
