public static class Solution
{
    /// <summary>
    /// Determines whether a list of integers contains two elements at distinct
    /// positions that sum to zero.
    /// </summary>
    /// <param name="numbers">The integers to search.</param>
    /// <returns>
    /// <c>true</c> if two distinct elements of the list sum to zero;
    /// otherwise, <c>false</c>.
    /// </returns>
    /// <example>
    /// <code>
    /// PairsSumToZero([1, 3, 5, 0])         // false
    /// PairsSumToZero([1, 3, -2, 1])        // false
    /// PairsSumToZero([1, 2, 3, 7])         // false
    /// PairsSumToZero([2, 4, -5, 3, 5, 7])  // true
    /// PairsSumToZero([1])                  // false
    /// </code>
    /// </example>
    public static bool PairsSumToZero(IReadOnlyList<long> numbers)
    {
        var seen = new HashSet<long>();
        foreach (long number in numbers)
        {
            // long.MinValue has no opposite in the range of long.
            if (number != long.MinValue && seen.Contains(-number))
            {
                return true;
            }

            seen.Add(number);
        }

        return false;
    }
}
