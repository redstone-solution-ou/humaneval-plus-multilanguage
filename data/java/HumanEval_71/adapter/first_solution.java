import java.math.BigDecimal;
import java.math.RoundingMode;

public class Solution {

    /**
     * Returns the area of the triangle with the given side lengths, rounded to
     * 2 decimal places, if the three sides form a valid triangle. Otherwise
     * returns -1.
     *
     * <p>Three sides make a valid triangle when the sum of any two sides is
     * greater than the third side.
     *
     * <p>Examples:
     * <pre>{@code
     * triangleArea(3, 4, 5)  // returns 6.0
     * triangleArea(1, 2, 10) // returns -1.0
     * }</pre>
     *
     * @param a the length of the first side
     * @param b the length of the second side
     * @param c the length of the third side
     * @return the area rounded to 2 decimal places, or -1 if the sides do not
     *         form a valid triangle
     */
    public static double triangleArea(double a, double b, double c) {
        if (a + b <= c || a + c <= b || b + c <= a) {
            return -1;
        }
        // Heron's formula
        double s = (a + b + c) / 2;
        double area = Math.sqrt(s * (s - a) * (s - b) * (s - c));
        return new BigDecimal(area).setScale(2, RoundingMode.HALF_EVEN).doubleValue();
    }
}
