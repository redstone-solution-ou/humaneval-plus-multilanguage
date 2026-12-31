public static class Solution
{
    /// <summary>
    /// Takes three numbers and determines whether all of them are integers
    /// and one of them is equal to the sum of the other two.
    /// </summary>
    /// <remarks>
    /// Each argument is either a boxed <see cref="long"/> (an integer) or a boxed
    /// <see cref="double"/> (a floating-point number). A <see cref="double"/> never counts
    /// as an integer, even when it has no fractional part (for example <c>3.0</c>).
    /// The integers can be anywhere in the range of <see cref="long"/>.
    /// </remarks>
    /// <param name="x">The first number, a <see cref="long"/> or a <see cref="double"/>.</param>
    /// <param name="y">The second number, a <see cref="long"/> or a <see cref="double"/>.</param>
    /// <param name="z">The third number, a <see cref="long"/> or a <see cref="double"/>.</param>
    /// <returns>
    /// <c>true</c> if all the numbers are integers and one of them is equal to the sum
    /// of the other two; <c>false</c> in any other case.
    /// </returns>
    /// <example>
    /// <code>
    /// Solution.AnyInt(5L, 2L, 7L)      // true
    /// Solution.AnyInt(3L, 2L, 2L)      // false
    /// Solution.AnyInt(3L, -2L, 1L)     // true
    /// Solution.AnyInt(3.6, -2.2, 2L)   // false
    /// </code>
    /// </example>
    public static bool AnyInt(object x, object y, object z)
    {
        if (x is not long a || y is not long b || z is not long c)
        {
            return false;
        }

        // The sum of two longs can overflow a long, so add in 128 bits.
        return (Int128)a + b == c || (Int128)a + c == b || (Int128)b + c == a;
    }
}
