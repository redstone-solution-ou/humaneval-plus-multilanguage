using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Compares two real numbers and returns the larger one, in its given type.
    /// Returns <c>null</c> if the values are equal.
    /// </summary>
    /// <remarks>
    /// Each argument is an integer (a <see cref="long"/>, or a <see cref="BigInteger"/> if the value
    /// does not fit in a <see cref="long"/>), a <see cref="double"/>, or a <see cref="string"/> that
    /// represents a real number.
    /// Note: if a real number is represented as a string, the decimal separator might be '.' or ','.
    /// </remarks>
    /// <example>
    /// <code>
    /// CompareOne(1L, 2.5)     // returns 2.5
    /// CompareOne(1L, "2,3")   // returns "2,3"
    /// CompareOne("5,1", "6")  // returns "6"
    /// CompareOne("1", 1L)     // returns null
    /// </code>
    /// </example>
    public static object? CompareOne(object a, object b)
    {
        throw new NotImplementedException();
    }
}
