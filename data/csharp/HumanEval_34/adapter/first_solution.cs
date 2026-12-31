public static class Solution
{
    /// <summary>
    /// Returns the unique elements of a list, sorted in ascending order.
    /// </summary>
    /// <param name="items">The list of elements, which may contain duplicates.</param>
    /// <returns>A new list with each distinct element once, in ascending order.</returns>
    /// <example>
    /// <code>
    /// Solution.Unique(new List&lt;long&gt; { 5, 3, 5, 2, 3, 3, 9, 0, 123 }) // returns [0, 2, 3, 5, 9, 123]
    /// </code>
    /// </example>
    public static List<T> Unique<T>(List<T> items) where T : IComparable<T>
    {
        return items.Distinct().Order().ToList();
    }
}
