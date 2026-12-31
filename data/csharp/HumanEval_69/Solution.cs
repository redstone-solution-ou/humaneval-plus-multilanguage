public static class Solution
{
    /// <summary>
    /// Returns the greatest integer in <paramref name="numbers"/> that is greater than zero and
    /// whose frequency is greater than or equal to the value of the integer itself.
    /// The frequency of an integer is the number of times it appears in the list.
    /// </summary>
    /// <param name="numbers">A non-empty list of positive integers.</param>
    /// <returns>The greatest such integer, or -1 if no such value exists.</returns>
    /// <example>
    /// <code>
    /// Solution.Search([4, 1, 2, 2, 3, 1])          // returns 2
    /// Solution.Search([1, 2, 2, 3, 3, 3, 4, 4, 4]) // returns 3
    /// Solution.Search([5, 5, 4, 4, 4])             // returns -1
    /// </code>
    /// </example>
    public static long Search(IReadOnlyList<long> numbers)
    {
        var counts = new Dictionary<long, long>();
        foreach (long number in numbers)
        {
            counts[number] = counts.GetValueOrDefault(number) + 1;
        }

        long best = -1;
        foreach (var (value, count) in counts)
        {
            if (value > 0 && count >= value && value > best)
            {
                best = value;
            }
        }

        return best;
    }
}
