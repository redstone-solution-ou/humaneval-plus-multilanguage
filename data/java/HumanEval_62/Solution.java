public class Solution {

    /**
     * Returns the derivative of a polynomial, in the same form as the input.
     *
     * <p>{@code xs} holds the coefficients of the polynomial
     * {@code xs[0] + xs[1] * x + xs[2] * x^2 + ...}.
     *
     * <p>Examples:
     * <pre>{@code
     * derivative(new double[] {3, 1, 2, 4, 5}) // returns {1.0, 4.0, 12.0, 20.0}
     * derivative(new double[] {1, 2, 3})       // returns {2.0, 6.0}
     * }</pre>
     *
     * @param xs the coefficients of the polynomial, from the lowest degree to the highest
     * @return the coefficients of the derivative, from the lowest degree to the highest;
     *         an empty array if {@code xs} has fewer than two coefficients
     */
    public static double[] derivative(double[] xs) {
        if (xs.length < 2) {
            return new double[0];
        }
        double[] result = new double[xs.length - 1];
        for (int i = 1; i < xs.length; i++) {
            result[i - 1] = i * xs[i];
        }
        return result;
    }
}
