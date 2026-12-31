import java.math.BigInteger;

public class Solution {

    /**
     * Returns the product of the odd digits of a positive integer.
     * Returns 0 if all digits are even.
     *
     * <p>For example:
     * <pre>{@code
     * digits(BigInteger.valueOf(1))    // returns 1
     * digits(BigInteger.valueOf(4))    // returns 0
     * digits(BigInteger.valueOf(235))  // returns 15
     * }</pre>
     *
     * @param n a positive integer, of any size
     * @return the product of the odd decimal digits of {@code n}, or 0 if there are none
     */
    public static BigInteger digits(BigInteger n) {
        BigInteger product = BigInteger.ONE;
        boolean hasOddDigit = false;
        String text = n.toString();
        for (int i = 0; i < text.length(); i++) {
            int digit = text.charAt(i) - '0';
            if (digit % 2 == 1) {
                product = product.multiply(BigInteger.valueOf(digit));
                hasOddDigit = true;
            }
        }
        return hasOddDigit ? product : BigInteger.ZERO;
    }
}
