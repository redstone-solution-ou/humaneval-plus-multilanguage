import java.math.BigInteger;

public class Solution {

    /**
     * Returns {@code true} if the number {@code x} is a simple power of {@code n},
     * and {@code false} in other cases.
     *
     * <p>{@code x} is a simple power of {@code n} if there is an integer {@code k >= 0}
     * such that <code>n<sup>k</sup> = x</code>, where <code>n<sup>0</sup> = 1</code>
     * for every {@code n}. Both numbers can be zero or negative.
     *
     * <p>For example (with the integers written as plain numbers):
     * <pre>{@code
     * isSimplePower(1, 4) => true
     * isSimplePower(2, 2) => true
     * isSimplePower(8, 2) => true
     * isSimplePower(3, 2) => false
     * isSimplePower(3, 1) => false
     * isSimplePower(5, 3) => false
     * }</pre>
     *
     * @param x the number to test
     * @param n the base
     * @return whether {@code x} is a simple power of {@code n}
     */
    public static boolean isSimplePower(BigInteger x, BigInteger n) {
        if (x.equals(BigInteger.ONE) || x.equals(n)) {
            return true;
        }
        if (n.abs().compareTo(BigInteger.ONE) <= 0) {
            // The powers of 0, 1 and -1 are only 1 and n itself.
            return false;
        }
        BigInteger power = n;
        while (power.abs().compareTo(x.abs()) < 0) {
            power = power.multiply(n);
        }
        return power.equals(x);
    }
}
