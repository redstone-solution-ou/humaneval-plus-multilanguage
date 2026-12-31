public class Solution {

    /**
     * Determines whether three side lengths form a right-angled triangle.
     *
     * <p>A right-angled triangle is a triangle in which one angle is a right angle,
     * that is, 90 degrees. The sides may be given in any order, so any of the three
     * may be the hypotenuse. The side lengths are compared exactly, without a tolerance.
     *
     * <p>Examples:
     * <pre>{@code
     * rightAngleTriangle(3, 4, 5) == true
     * rightAngleTriangle(1, 2, 3) == false
     * }</pre>
     *
     * @param a the length of the first side
     * @param b the length of the second side
     * @param c the length of the third side
     * @return {@code true} if the three sides form a right-angled triangle,
     *         {@code false} otherwise
     */
    public static boolean rightAngleTriangle(double a, double b, double c) {
        double a2 = a * a;
        double b2 = b * b;
        double c2 = c * c;
        return a2 == b2 + c2 || b2 == a2 + c2 || c2 == a2 + b2;
    }
}
