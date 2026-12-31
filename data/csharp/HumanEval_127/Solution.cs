public static class Solution
{
    /// <summary>
    /// Determines whether the length of the intersection of two intervals is a prime number.
    /// </summary>
    /// <remarks>
    /// <para>
    /// Each interval is a pair of integers, for example (Start, End) = (1, 2).
    /// The intervals are closed, which means that the interval (Start, End)
    /// includes both Start and End. For each given interval, it is assumed that
    /// its start is less than or equal to its end.
    /// </para>
    /// <para>
    /// For example, the intersection of the intervals (1, 3) and (2, 4) is (2, 3),
    /// whose length is 1, which is not a prime number.
    /// </para>
    /// </remarks>
    /// <param name="interval1">The first closed interval.</param>
    /// <param name="interval2">The second closed interval.</param>
    /// <returns>
    /// "YES" if the length of the intersection is a prime number; otherwise "NO".
    /// If the two intervals don't intersect, the result is "NO".
    /// </returns>
    /// <example>
    /// <code>
    /// Intersection((1, 2), (2, 3));     // returns "NO"
    /// Intersection((-1, 1), (0, 4));    // returns "NO"
    /// Intersection((-3, -1), (-5, 5));  // returns "YES"
    /// </code>
    /// </example>
    public static string Intersection((long Start, long End) interval1, (long Start, long End) interval2)
    {
        long start = Math.Max(interval1.Start, interval2.Start);
        long end = Math.Min(interval1.End, interval2.End);
        return end > start && IsPrime(end - start) ? "YES" : "NO";
    }

    private static bool IsPrime(long n)
    {
        if (n < 2)
        {
            return false;
        }

        if (n % 2 == 0)
        {
            return n == 2;
        }

        for (long d = 3; d <= n / d; d += 2)
        {
            if (n % d == 0)
            {
                return false;
            }
        }

        return true;
    }
}
