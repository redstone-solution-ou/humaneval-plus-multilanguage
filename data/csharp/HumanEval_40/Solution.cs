public static class Solution
{
    /// <summary>
    /// Determines whether the list contains three elements at distinct positions
    /// that sum to zero. Equal values at different positions count as different elements.
    /// </summary>
    /// <param name="numbers">The list of integers to search.</param>
    /// <returns>
    /// <c>true</c> if three elements at distinct positions sum to zero; otherwise, <c>false</c>.
    /// </returns>
    /// <example>
    /// <code>
    /// Solution.TriplesSumToZero([1, 3, 5, 0])         // false
    /// Solution.TriplesSumToZero([1, 3, -2, 1])        // true
    /// Solution.TriplesSumToZero([1, 2, 3, 7])         // false
    /// Solution.TriplesSumToZero([2, 4, -5, 3, 9, 7])  // true
    /// Solution.TriplesSumToZero([1])                  // false
    /// </code>
    /// </example>
    public static bool TriplesSumToZero(IReadOnlyList<long> numbers)
    {
        for (int i = 0; i < numbers.Count; i++)
        {
            var seen = new HashSet<long>();
            for (int j = i + 1; j < numbers.Count; j++)
            {
                if (seen.Contains(-numbers[i] - numbers[j]))
                {
                    return true;
                }

                seen.Add(numbers[j]);
            }
        }

        return false;
    }
}
