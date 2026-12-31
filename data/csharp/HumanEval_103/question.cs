public static class Solution
{
    /// <summary>
    /// Computes the average of the integers from <paramref name="n"/> through <paramref name="m"/>
    /// (both included), rounds it to the nearest integer, and converts that integer to binary.
    /// An average exactly halfway between two integers is rounded to the even one.
    /// </summary>
    /// <param name="n">The first integer of the range (positive).</param>
    /// <param name="m">The last integer of the range (positive).</param>
    /// <returns>
    /// A <see cref="string"/> with the binary digits of the rounded average, prefixed with "0b";
    /// or the <see cref="long"/> value <c>-1L</c> if <paramref name="n"/> is greater than <paramref name="m"/>.
    /// </returns>
    /// <example>
    /// <code>
    /// RoundedAvg(1, 5)   // "0b11"
    /// RoundedAvg(7, 5)   // -1L
    /// RoundedAvg(10, 20) // "0b1111"
    /// RoundedAvg(20, 33) // "0b11010"
    /// </code>
    /// </example>
    public static object RoundedAvg(long n, long m)
    {
        throw new NotImplementedException();
    }
}
