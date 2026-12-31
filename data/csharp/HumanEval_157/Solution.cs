public static class Solution
{
    /// <summary>
    /// Determines whether three side lengths form a right-angled triangle.
    /// A right-angled triangle is a triangle in which one angle is a right angle (90 degrees).
    /// </summary>
    /// <remarks>
    /// The sides can be given in any order: the hypotenuse can be any of the three.
    /// The check is exact, with no tolerance for rounding.
    /// </remarks>
    /// <param name="a">The length of the first side.</param>
    /// <param name="b">The length of the second side.</param>
    /// <param name="c">The length of the third side.</param>
    /// <returns>
    /// <c>true</c> if the three sides form a right-angled triangle; otherwise, <c>false</c>.
    /// </returns>
    /// <example>
    /// <code>
    /// Solution.RightAngleTriangle(3, 4, 5) // true
    /// Solution.RightAngleTriangle(1, 2, 3) // false
    /// </code>
    /// </example>
    public static bool RightAngleTriangle(double a, double b, double c)
    {
        double a2 = a * a;
        double b2 = b * b;
        double c2 = c * c;
        return a2 == b2 + c2 || b2 == a2 + c2 || c2 == a2 + b2;
    }
}
