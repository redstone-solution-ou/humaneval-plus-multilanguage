public class Solution {

    /**
     * Compares two real numbers and returns the larger one, unchanged and in its given type.
     *
     * <p>Each argument is one of:
     * <ul>
     *   <li>an integer: a {@code Long}, or a {@code BigInteger} when it does not fit in a {@code long};</li>
     *   <li>a floating-point number: a {@code Double};</li>
     *   <li>a {@code String} that represents a real number, where the decimal separator
     *       may be {@code '.'} or {@code ','}.</li>
     * </ul>
     *
     * <p>The numbers are compared by their {@code double} values.
     *
     * <pre>{@code
     * compareOne(1L, 2.5)      // returns 2.5
     * compareOne(1L, "2,3")    // returns "2,3"
     * compareOne("5,1", "6")   // returns "6"
     * compareOne("1", 1L)      // returns null
     * }</pre>
     *
     * @param a the first number
     * @param b the second number
     * @return the argument with the larger value, or {@code null} if the values are equal
     */
    public static Object compareOne(Object a, Object b) {
        double x = toDouble(a);
        double y = toDouble(b);
        if (x == y) {
            return null;
        }
        return x > y ? a : b;
    }

    private static double toDouble(Object value) {
        return switch (value) {
            case Number n -> n.doubleValue();
            case String s -> Double.parseDouble(s.replace(',', '.'));
            default -> throw new IllegalArgumentException("not a real number: " + value);
        };
    }
}
