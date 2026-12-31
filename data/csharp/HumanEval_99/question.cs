using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Returns the integer closest to the number represented by <paramref name="value"/>.
    /// If the number is equidistant from two integers, it is rounded away from zero.
    /// </summary>
    /// <remarks>
    /// <para>
    /// Rounding away from zero means that if the given number is equidistant from two
    /// integers, the one to return is the one that is the farthest from zero. For example,
    /// <c>ClosestInteger("14.5")</c> should return <c>15</c> and
    /// <c>ClosestInteger("-14.5")</c> should return <c>-15</c>.
    /// </para>
    /// </remarks>
    /// <param name="value">The string representation of a number.</param>
    /// <returns>The closest integer, with ties rounded away from zero.</returns>
    /// <example>
    /// <code>
    /// ClosestInteger("10")   // returns 10
    /// ClosestInteger("15.3") // returns 15
    /// </code>
    /// </example>
    public static BigInteger ClosestInteger(string value)
    {
        throw new NotImplementedException();
    }
}
