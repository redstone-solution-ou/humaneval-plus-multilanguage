public class Solution {

    /**
     * Evaluates the polynomial with coefficients {@code xs} at the point {@code x}.
     *
     * @param xs the coefficients, from the constant term upwards
     * @param x the point at which to evaluate the polynomial
     * @return {@code xs[0] + xs[1] * x + xs[2] * x^2 + ... + xs[n] * x^n}
     */
    public static double poly(double[] xs, double x) {
        double sum = 0.0;
        for (int i = 0; i < xs.length; i++) {
            sum += xs[i] * Math.pow(x, i);
        }
        return sum;
    }

    /**
     * Finds a zero of a polynomial, that is, a value {@code x} such that
     * {@code poly(xs, x)} is 0.
     *
     * <p>Only one zero is returned, even if there are many.
     * Moreover, {@code xs} always has an even number of coefficients and a non-zero
     * largest coefficient, as this guarantees a solution.
     *
     * <p>Examples (results rounded to 2 decimals):
     * <pre>{@code
     * findZero(new double[] {1, 2})           // -0.5, for f(x) = 1 + 2x
     * findZero(new double[] {-6, 11, -6, 1})  // 1.0, for (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
     * }</pre>
     *
     * @param xs the coefficients of the polynomial, from the constant term upwards
     * @return a zero of the polynomial
     */
    public static double findZero(double[] xs) {
        throw new UnsupportedOperationException("not implemented");
    }
}
