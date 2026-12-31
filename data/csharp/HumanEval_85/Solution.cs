public static class Solution
{
    /// <summary>
    /// Returns the sum of the even elements of a non-empty list of integers
    /// that are at odd (zero-based) indices.
    /// </summary>
    /// <param name="numbers">A non-empty list of integers.</param>
    /// <returns>The sum of the even elements at odd indices.</returns>
    /// <example>
    /// <code>
    /// Solution.Add([4, 2, 6, 7]) // returns 2
    /// </code>
    /// </example>
    public static long Add(IReadOnlyList<long> numbers)
    {
        long sum = 0;
        for (int i = 1; i < numbers.Count; i += 2)
        {
            if (numbers[i] % 2 == 0)
            {
                sum += numbers[i];
            }
        }

        return sum;
    }
}
