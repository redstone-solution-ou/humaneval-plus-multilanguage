public static class Solution
{
    /// <summary>
    /// You are given a positive integer <paramref name="n"/>. Consider the integer array a of length n where,
    /// for each i (1 ≤ i ≤ n), the value of a[i] is i * i - i + 1 (the indices start at 1).
    /// Returns the number of triples (a[i], a[j], a[k]) with i &lt; j &lt; k
    /// for which a[i] + a[j] + a[k] is a multiple of 3.
    /// </summary>
    /// <param name="n">The length of the array, a positive integer.</param>
    /// <returns>The number of valid triples.</returns>
    /// <example>
    /// <code>
    /// Solution.GetMaxTriples(5) // returns 1
    /// // a = [1, 3, 7, 13, 21]
    /// // The only valid triple is (1, 7, 13).
    /// </code>
    /// </example>
    public static long GetMaxTriples(long n)
    {
        // a[i] mod 3 is 0 when i mod 3 is 2, and 1 otherwise; it is never 2.
        // So a sum is a multiple of 3 only when all three remainders are equal.
        long zeros = (n + 1) / 3;
        long ones = n - zeros;
        return ChooseThree(zeros) + ChooseThree(ones);
    }

    private static long ChooseThree(long m) => m * (m - 1) * (m - 2) / 6;
}
