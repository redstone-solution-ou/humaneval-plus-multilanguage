public class Solution {

    /**
     * Determines whether the product {@code x * n} of two fractions is a whole number.
     *
     * <p>Both {@code x} and {@code n} are string representations of a fraction, in the format
     * {@code <numerator>/<denominator>}, where both the numerator and the denominator are
     * positive whole numbers that fit in a {@code long}.
     *
     * <p>You can assume that {@code x} and {@code n} are valid fractions, and that they do not
     * have zero as denominator.
     *
     * <pre>{@code
     * simplify("1/5", "5/1")   // returns true
     * simplify("1/6", "2/1")   // returns false
     * simplify("7/10", "10/2") // returns false
     * }</pre>
     *
     * @param x the first fraction
     * @param n the second fraction
     * @return {@code true} if {@code x * n} evaluates to a whole number, {@code false} otherwise
     */
    public static boolean simplify(String x, String n) {
        long[] a = parseReduced(x);
        long[] b = parseReduced(n);
        // Both fractions are in lowest terms, so each denominator must divide
        // the numerator of the other fraction. This avoids overflowing products.
        return b[0] % a[1] == 0 && a[0] % b[1] == 0;
    }

    /** Parses a fraction and returns its numerator and denominator in lowest terms. */
    private static long[] parseReduced(String fraction) {
        String[] parts = fraction.split("/");
        long numerator = Long.parseLong(parts[0]);
        long denominator = Long.parseLong(parts[1]);
        long divisor = gcd(numerator, denominator);
        return new long[] {numerator / divisor, denominator / divisor};
    }

    private static long gcd(long a, long b) {
        while (b != 0) {
            long remainder = a % b;
            a = b;
            b = remainder;
        }
        return a;
    }
}
