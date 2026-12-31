import java.util.ArrayList;
import java.util.List;

public class Solution {

    /**
     * Returns the prime factors of the given integer, ordered from smallest to largest.
     *
     * <p>Each factor is listed as many times as it appears in the factorization, so the
     * product of all the returned factors is equal to {@code n}.
     *
     * <p>Examples:
     * <pre>{@code
     * factorize(8)  // returns [2, 2, 2]
     * factorize(25) // returns [5, 5]
     * factorize(70) // returns [2, 5, 7]
     * }</pre>
     *
     * @param n the integer to factorize
     * @return the list of the prime factors of {@code n}, in ascending order
     */
    public static List<Long> factorize(long n) {
        List<Long> factors = new ArrayList<>();
        long remaining = n;
        for (long p = 2; p <= remaining / p; p++) {
            while (remaining % p == 0) {
                factors.add(p);
                remaining /= p;
            }
        }
        if (remaining > 1) {
            factors.add(remaining);
        }
        return factors;
    }
}
