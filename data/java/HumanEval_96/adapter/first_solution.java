import java.util.ArrayList;
import java.util.List;

public class Solution {

    /**
     * Returns all the prime numbers that are strictly less than {@code n}, in ascending order.
     *
     * <p>Examples:
     * <pre>{@code
     * countUpTo(5)  returns [2, 3]
     * countUpTo(11) returns [2, 3, 5, 7]
     * countUpTo(0)  returns []
     * countUpTo(20) returns [2, 3, 5, 7, 11, 13, 17, 19]
     * countUpTo(1)  returns []
     * countUpTo(18) returns [2, 3, 5, 7, 11, 13, 17]
     * }</pre>
     *
     * @param n the exclusive upper bound, a non-negative integer
     * @return the list of the primes less than {@code n}, in ascending order; empty if there are none
     */
    public static List<Long> countUpTo(long n) {
        List<Long> primes = new ArrayList<>();
        for (long candidate = 2; candidate < n; candidate++) {
            if (hasNoDivisorIn(primes, candidate)) {
                primes.add(candidate);
            }
        }
        return primes;
    }

    /** Checks {@code candidate} against the smaller primes, up to its square root. */
    private static boolean hasNoDivisorIn(List<Long> primes, long candidate) {
        for (long prime : primes) {
            if (prime > candidate / prime) {
                break;
            }
            if (candidate % prime == 0) {
                return false;
            }
        }
        return true;
    }
}
