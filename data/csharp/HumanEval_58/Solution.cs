public static class Solution
{
    /// <summary>
    /// Returns the sorted unique common elements of two lists.
    /// </summary>
    /// <example>
    /// <code>
    /// Common([1, 4, 3, 34, 653, 2, 5], [5, 7, 1, 5, 9, 653, 121]) // returns [1, 5, 653]
    /// Common([5, 3, 2, 8], [3, 2]) // returns [2, 3]
    /// </code>
    /// </example>
    public static List<long> Common(List<long> l1, List<long> l2)
    {
        return l1.Intersect(l2).Order().ToList();
    }
}
