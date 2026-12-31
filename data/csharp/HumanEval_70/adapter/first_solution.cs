public static class Solution
{
    /// <summary>
    /// Given a list of integers, returns the list in strange order.
    /// Strange sorting is when you start with the minimum value,
    /// then take the maximum of the remaining integers, then the minimum, and so on.
    /// </summary>
    /// <param name="numbers">The integers to sort.</param>
    /// <returns>A list with the same integers in strange order.</returns>
    /// <example>
    /// <code>
    /// StrangeSortList([1, 2, 3, 4]) // returns [1, 4, 2, 3]
    /// StrangeSortList([5, 5, 5, 5]) // returns [5, 5, 5, 5]
    /// StrangeSortList([])           // returns []
    /// </code>
    /// </example>
    public static List<long> StrangeSortList(List<long> numbers)
    {
        var sorted = new List<long>(numbers);
        sorted.Sort();

        var result = new List<long>(sorted.Count);
        int low = 0;
        int high = sorted.Count - 1;
        while (low <= high)
        {
            result.Add(sorted[low++]);
            if (low <= high)
            {
                result.Add(sorted[high--]);
            }
        }

        return result;
    }
}
