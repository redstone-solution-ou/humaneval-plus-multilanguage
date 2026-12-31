public static class Solution
{
    /// <summary>
    /// Given the lengths of the three sides of a triangle, returns the area of
    /// the triangle rounded to 2 decimal places if the three sides form a valid triangle.
    /// Otherwise returns -1.
    /// Three sides make a valid triangle when the sum of any two sides is greater
    /// than the third side.
    /// </summary>
    /// <param name="a">The length of the first side.</param>
    /// <param name="b">The length of the second side.</param>
    /// <param name="c">The length of the third side.</param>
    /// <returns>The area rounded to 2 decimal places, or -1 if the triangle is not valid.</returns>
    /// <example>
    /// <code>
    /// TriangleArea(3, 4, 5) == 6.00
    /// TriangleArea(1, 2, 10) == -1
    /// </code>
    /// </example>
    public static double TriangleArea(double a, double b, double c)
    {
        if (a + b <= c || a + c <= b || b + c <= a)
        {
            return -1;
        }

        // Heron's formula.
        double s = (a + b + c) / 2;
        double area = Math.Sqrt(s * (s - a) * (s - b) * (s - c));
        return Math.Round(area, 2);
    }
}
