import java.math.BigDecimal;
import java.math.BigInteger;
import java.math.RoundingMode;

public class Solution {

    /**
     * Returns the integer closest to the number represented by the given string.
     * If the number is equidistant from two integers, it is rounded away from zero.
     *
     * <p>Examples:
     * <pre>{@code
     * closestInteger("10")   // returns 10
     * closestInteger("15.3") // returns 15
     * }</pre>
     *
     * <p>Note: rounding away from zero means that if the given number is equidistant
     * from two integers, the one to return is the one that is the farthest from zero.
     * For example, {@code closestInteger("14.5")} returns 15 and
     * {@code closestInteger("-14.5")} returns -15.
     *
     * @param value the string representation of a number
     * @return the closest integer to the number
     */
    public static BigInteger closestInteger(String value) {
        // The exact decimal value of the string; HALF_UP rounds ties away from zero, for negative numbers too.
        return new BigDecimal(value.strip()).setScale(0, RoundingMode.HALF_UP).toBigInteger();
    }
}
