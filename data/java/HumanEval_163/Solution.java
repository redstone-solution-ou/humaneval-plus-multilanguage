import java.util.ArrayList;
import java.util.List;

public class Solution {

    /**
     * Given two positive integers {@code a} and {@code b}, returns the even digits
     * between {@code a} and {@code b}, in ascending order.
     *
     * <p>For example:
     * <pre>{@code
     * generateIntegers(2, 8)   // returns [2, 4, 6, 8]
     * generateIntegers(8, 2)   // returns [2, 4, 6, 8]
     * generateIntegers(10, 14) // returns []
     * }</pre>
     */
    public static List<Long> generateIntegers(long a, long b) {
        long low = Math.min(a, b);
        long high = Math.max(a, b);
        List<Long> result = new ArrayList<>();
        for (long digit = 2; digit <= 8; digit += 2) {
            if (low <= digit && digit <= high) {
                result.add(digit);
            }
        }
        return result;
    }
}
