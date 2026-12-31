import java.math.BigInteger;
import java.util.List;

public class Solution {

    /**
     * Returns the number of elements of the given list whose sum of digits is
     * greater than 0.
     *
     * <p>If a number is negative, then its first signed digit is negative:
     * for example, -123 has the signed digits -1, 2 and 3.
     *
     * <p>Examples:
     * <pre>{@code
     * countNums(List.of()) == 0
     * countNums(List.of(BigInteger.valueOf(-1), BigInteger.valueOf(11), BigInteger.valueOf(-11))) == 1
     * countNums(List.of(BigInteger.valueOf(1), BigInteger.valueOf(1), BigInteger.valueOf(2))) == 3
     * }</pre>
     *
     * @param arr the integers to examine
     * @return the number of elements whose sum of signed digits is greater than 0
     */
    public static long countNums(List<BigInteger> arr) {
        return arr.stream().filter(n -> signedDigitSum(n) > 0).count();
    }

    private static long signedDigitSum(BigInteger n) {
        String digits = n.abs().toString();
        long sum = 0;
        for (int i = 0; i < digits.length(); i++) {
            int digit = digits.charAt(i) - '0';
            sum += (i == 0 && n.signum() < 0) ? -digit : digit;
        }
        return sum;
    }
}
