public static class Solution
{
    /// <summary>
    /// Given two positive integers <paramref name="a"/> and <paramref name="b"/>, returns the even
    /// digits between <paramref name="a"/> and <paramref name="b"/>, in ascending order.
    /// </summary>
    /// <example>
    /// <code>
    /// GenerateIntegers(2, 8)   // => [2, 4, 6, 8]
    /// GenerateIntegers(8, 2)   // => [2, 4, 6, 8]
    /// GenerateIntegers(10, 14) // => []
    /// </code>
    /// </example>
    public static List<long> GenerateIntegers(long a, long b)
    {
        long low = Math.Min(a, b);
        long high = Math.Max(a, b);
        var result = new List<long>();
        for (long digit = 2; digit <= 8; digit += 2)
        {
            if (low <= digit && digit <= high)
            {
                result.Add(digit);
            }
        }
        return result;
    }
}
