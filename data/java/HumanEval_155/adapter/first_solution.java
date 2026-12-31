import java.math.BigInteger;

public class Solution {

    /**
     * The number of even and odd decimal digits of an integer.
     *
     * @param even the number of even digits
     * @param odd  the number of odd digits
     */
    public record DigitCounts(long even, long odd) {}

    /**
     * Given an integer, returns the number of its even and odd decimal digits, respectively.
     *
     * <p>Examples:
     * <pre>{@code
     * evenOddCount(BigInteger.valueOf(-12)) ==> DigitCounts[even=1, odd=1]
     * evenOddCount(BigInteger.valueOf(123)) ==> DigitCounts[even=1, odd=2]
     * }</pre>
     *
     * @param num the integer whose digits are counted
     * @return the number of even digits and the number of odd digits
     */
    public static DigitCounts evenOddCount(BigInteger num) {
        String digits = num.abs().toString();
        long even = digits.chars().filter(d -> (d - '0') % 2 == 0).count();
        return new DigitCounts(even, digits.length() - even);
    }
}
