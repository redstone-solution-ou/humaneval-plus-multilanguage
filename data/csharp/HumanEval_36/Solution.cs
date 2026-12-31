public static class Solution
{
    /// <summary>
    /// Returns the number of times the digit 7 appears in the non-negative integers
    /// less than <paramref name="n"/> that are divisible by 11 or 13.
    /// </summary>
    /// <param name="n">The exclusive upper bound of the integers to examine.</param>
    /// <returns>The total number of occurrences of the digit 7.</returns>
    /// <example>
    /// <code>
    /// Solution.FizzBuzz(50) // returns 0
    /// Solution.FizzBuzz(78) // returns 2
    /// Solution.FizzBuzz(79) // returns 3
    /// </code>
    /// </example>
    public static long FizzBuzz(long n)
    {
        long count = 0;
        for (long i = 0; i < n; i++)
        {
            if (i % 11 == 0 || i % 13 == 0)
            {
                count += CountSevens(i);
            }
        }
        return count;
    }

    private static long CountSevens(long value)
    {
        long count = 0;
        while (value > 0)
        {
            if (value % 10 == 7)
            {
                count++;
            }
            value /= 10;
        }
        return count;
    }
}
