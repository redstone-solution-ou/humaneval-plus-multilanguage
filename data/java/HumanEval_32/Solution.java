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
     * {@code poly(xs, x)} is 0 (up to an absolute error of 1e-4).
     *
     * <p>Only one zero is returned, even if there are many; any of them is accepted.
     * The array {@code xs} always has an even number of coefficients, and its last
     * coefficient is non-zero, which guarantees that a solution exists.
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
        // Newton's method from 0: it converges to a zero of small magnitude, where
        // the evaluation in doubles is accurate.
        double[] dxs = new double[Math.max(xs.length - 1, 0)];
        for (int i = 1; i < xs.length; i++) {
            dxs[i - 1] = xs[i] * i;
        }
        double x = 0.0;
        double newtonBest = x;
        double newtonResidual = Math.abs(poly(xs, x));
        for (int iteration = 0; iteration < 1000 && newtonResidual > 1e-9; iteration++) {
            double fx = poly(xs, x);
            double dfx = poly(dxs, x);
            double next = x - fx / dfx;
            if (Double.isNaN(next) || Double.isInfinite(next) || next == x) {
                break;
            }
            x = next;
            double residual = Math.abs(poly(xs, x));
            if (residual < newtonResidual) {
                newtonBest = x;
                newtonResidual = residual;
            }
        }
        if (newtonResidual <= 1e-5) {
            return newtonBest;
        }

        // Fallback: widen the interval until the polynomial changes sign over it.
        double begin = -1.0;
        double end = 1.0;
        double atBegin = poly(xs, begin);
        double atEnd = poly(xs, end);
        while (Math.signum(atBegin) * Math.signum(atEnd) > 0) {
            begin *= 2;
            end *= 2;
            atBegin = poly(xs, begin);
            atEnd = poly(xs, end);
        }

        // Bisect down to adjacent doubles, keeping the point with the smallest residual.
        double best = Math.abs(atBegin) <= Math.abs(atEnd) ? begin : end;
        double bestResidual = Math.min(Math.abs(atBegin), Math.abs(atEnd));
        while (bestResidual > 0) {
            double center = (begin + end) / 2;
            if (center <= begin || center >= end) {
                break;
            }
            double atCenter = poly(xs, center);
            if (Math.abs(atCenter) < bestResidual) {
                best = center;
                bestResidual = Math.abs(atCenter);
            }
            if (Math.signum(atCenter) == Math.signum(atBegin)) {
                begin = center;
            } else {
                end = center;
            }
        }
        return bestResidual <= newtonResidual ? best : newtonBest;
    }
}
