public static class Solution
{
    /// <summary>
    /// Inserts the number <paramref name="delimiter"/> between every two consecutive elements
    /// of the input list <paramref name="numbers"/>.
    /// </summary>
    /// <param name="numbers">The input list. It is not modified.</param>
    /// <param name="delimiter">The number to insert between consecutive elements.</param>
    /// <returns>A new list with the delimiter between every two consecutive elements.</returns>
    /// <example>
    /// <code>
    /// Solution.Intersperse([], 4)        // returns []
    /// Solution.Intersperse([1, 2, 3], 4) // returns [1, 4, 2, 4, 3]
    /// </code>
    /// </example>
    public static List<long> Intersperse(List<long> numbers, long delimiter)
    {
        var result = new List<long>();
        for (int i = 0; i < numbers.Count; i++)
        {
            if (i > 0)
            {
                result.Add(delimiter);
            }
            result.Add(numbers[i]);
        }
        return result;
    }
}
