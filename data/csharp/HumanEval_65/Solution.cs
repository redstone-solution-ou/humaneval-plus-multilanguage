using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Circularly shifts the decimal digits of the non-negative integer <paramref name="x"/>
    /// to the right by <paramref name="shift"/> positions and returns the result as a string.
    /// If <paramref name="shift"/> is greater than the number of digits, returns the digits reversed.
    /// </summary>
    /// <param name="x">The non-negative integer whose digits are shifted.</param>
    /// <param name="shift">The non-negative number of positions to shift by.</param>
    /// <returns>The shifted (or reversed) digits, including any leading zeros.</returns>
    /// <example>
    /// <code>
    /// CircularShift(12, 1) // returns "21"
    /// CircularShift(12, 2) // returns "12"
    /// </code>
    /// </example>
    public static string CircularShift(BigInteger x, BigInteger shift)
    {
        string digits = x.ToString();
        if (shift > digits.Length)
        {
            char[] reversed = digits.ToCharArray();
            Array.Reverse(reversed);
            return new string(reversed);
        }

        int split = digits.Length - (int)shift;
        return digits.Substring(split) + digits.Substring(0, split);
    }
}
