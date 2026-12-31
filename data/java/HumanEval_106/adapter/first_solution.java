import java.math.BigInteger;
import java.util.ArrayList;
import java.util.List;

public class Solution {

    /**
     * Returns a list of size {@code n} such that the value of the element at index {@code i}
     * is the factorial of {@code i} if {@code i} is even, or the sum of the numbers from 1 to
     * {@code i} otherwise.
     *
     * <p>{@code i} starts from 1. The factorial of {@code i} is the multiplication of the
     * numbers from 1 to {@code i} (1 * 2 * ... * i).
     *
     * <p>Example:
     * <pre>{@code
     * f(5) // returns [1, 2, 6, 24, 15]
     * }</pre>
     *
     * @param n the size of the list, at least 0
     * @return the list of the {@code n} values
     */
    public static List<BigInteger> f(long n) {
        List<BigInteger> result = new ArrayList<>();
        BigInteger factorial = BigInteger.ONE;
        BigInteger sum = BigInteger.ZERO;
        for (long i = 1; i <= n; i++) {
            BigInteger value = BigInteger.valueOf(i);
            factorial = factorial.multiply(value);
            sum = sum.add(value);
            result.add(i % 2 == 0 ? factorial : sum);
        }
        return result;
    }
}
