import java.math.BigInteger;

public class Solution {

    /**
     * Returns the special factorial of {@code n}, also known as the Brazilian factorial.
     *
     * <p>The Brazilian factorial is defined as:
     *
     * <pre>{@code
     * brazilianFactorial(n) = n! * (n-1)! * (n-2)! * ... * 1!
     * }</pre>
     *
     * where {@code n > 0}.
     *
     * <p>For example:
     *
     * <pre>{@code
     * specialFactorial(4) // returns 288
     * }</pre>
     *
     * @param n a positive integer
     * @return the special factorial of {@code n}
     */
    public static BigInteger specialFactorial(long n) {
        BigInteger factorial = BigInteger.ONE;
        BigInteger result = BigInteger.ONE;
        for (long i = 2; i <= n; i++) {
            factorial = factorial.multiply(BigInteger.valueOf(i));
            result = result.multiply(factorial);
        }
        return result;
    }
}
