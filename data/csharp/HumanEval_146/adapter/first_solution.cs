public static class Solution
{
    /// <summary>
    /// Returns the number of elements in <paramref name="nums"/> that are greater than 10
    /// and whose first and last digits are both odd (1, 3, 5, 7, 9).
    /// </summary>
    /// <param name="nums">The numbers to examine.</param>
    /// <returns>The number of elements that satisfy both conditions.</returns>
    /// <example>
    /// <code>
    /// Solution.SpecialFilter([15, -73, 14, -15]);         // returns 1
    /// Solution.SpecialFilter([33, -2, -3, 45, 21, 109]);  // returns 2
    /// </code>
    /// </example>
    public static long SpecialFilter(IReadOnlyList<long> nums)
    {
        return nums.LongCount(n => n > 10 && n % 2 != 0 && FirstDigit(n) % 2 != 0);
    }

    private static long FirstDigit(long n)
    {
        while (n >= 10)
        {
            n /= 10;
        }

        return n;
    }
}
