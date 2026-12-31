import java.math.BigInteger;

public class Solution {

    /**
     * Returns 2<sup>n</sup> modulo {@code p} (be aware of numerics).
     *
     * <pre>{@code
     * modp(3, 5)      // 3
     * modp(1101, 101) // 2
     * modp(0, 101)    // 1
     * modp(3, 11)     // 8
     * modp(100, 101)  // 1
     * }</pre>
     *
     * @param n the exponent, non-negative
     * @param p the modulus, positive
     * @return 2<sup>n</sup> modulo {@code p}
     */
    public static long modp(long n, long p) {
        // BigInteger keeps the intermediate products exact for every long modulus.
        return BigInteger.TWO.modPow(BigInteger.valueOf(n), BigInteger.valueOf(p)).longValueExact();
    }
}
