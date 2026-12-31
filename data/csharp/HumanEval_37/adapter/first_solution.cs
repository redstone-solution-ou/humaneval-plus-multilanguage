public static class Solution
{
    /// <summary>
    /// Takes a list <paramref name="l"/> and returns a new list that is identical to
    /// <paramref name="l"/> at the odd indices, while its values at the even indices are
    /// the values at the even indices of <paramref name="l"/>, but sorted in ascending order.
    /// Indices are zero-based.
    /// </summary>
    /// <example>
    /// <code>
    /// SortEven(new List&lt;long&gt; { 1, 2, 3 })    // returns [1, 2, 3]
    /// SortEven(new List&lt;long&gt; { 5, 6, 3, 4 }) // returns [3, 6, 5, 4]
    /// </code>
    /// </example>
    public static List<T> SortEven<T>(List<T> l) where T : IComparable<T>
    {
        var evens = l.Where((_, i) => i % 2 == 0).ToList();
        evens.Sort();
        return l.Select((x, i) => i % 2 == 0 ? evens[i / 2] : x).ToList();
    }
}
