using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Converts a non-negative number to its binary representation.
    /// Each character of the binary representation is '0' or '1', and it has no
    /// leading zeros (the number 0 is represented as "0").
    /// The returned string has the extra characters "db" at the beginning and at
    /// the end. They are there to help with the format.
    /// </summary>
    /// <param name="number">The non-negative number to convert.</param>
    /// <returns>The binary digits of <paramref name="number"/>, between "db" and "db".</returns>
    /// <example>
    /// <code>
    /// Solution.DecimalToBinary(15)   // returns "db1111db"
    /// Solution.DecimalToBinary(32)   // returns "db100000db"
    /// </code>
    /// </example>
    public static string DecimalToBinary(BigInteger number)
    {
        // The "B" format can add a leading sign bit, so strip the leading zeros.
        string digits = number.ToString("B").TrimStart('0');
        if (digits.Length == 0)
        {
            digits = "0";
        }

        return $"db{digits}db";
    }
}
