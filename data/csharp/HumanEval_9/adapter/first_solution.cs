public static class Solution
{
    /// <summary>
    /// From a given list of integers, generates a list of the rolling maximum
    /// element found up to each given moment in the sequence.
    /// </summary>
    /// <example>
    /// <code>
    /// RollingMax([1, 2, 3, 2, 3, 4, 2]) // returns [1, 2, 3, 3, 3, 4, 4]
    /// </code>
    /// </example>
    public static List<long> RollingMax(IReadOnlyList<long> numbers)
    {
        var result = new List<long>(numbers.Count);
        long max = long.MinValue;
        foreach (long number in numbers)
        {
            max = Math.Max(max, number);
            result.Add(max);
        }
        return result;
    }
}
