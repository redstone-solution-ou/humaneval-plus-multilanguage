public static class Solution
{
    /// <summary>
    /// Determines whether it is possible to exchange elements between two lists of numbers
    /// so that <paramref name="lst1"/> becomes a list of only even numbers.
    /// There is no limit on the number of elements exchanged between
    /// <paramref name="lst1"/> and <paramref name="lst2"/>.
    /// </summary>
    /// <param name="lst1">The list whose elements must all become even. It is non-empty.</param>
    /// <param name="lst2">The list to exchange elements with. It is non-empty.</param>
    /// <returns>
    /// <c>"YES"</c> if elements can be exchanged so that all the elements of
    /// <paramref name="lst1"/> are even; otherwise, <c>"NO"</c>.
    /// </returns>
    /// <example>
    /// <code>
    /// Solution.Exchange([1, 2, 3, 4], [1, 2, 3, 4]) // returns "YES"
    /// Solution.Exchange([1, 2, 3, 4], [1, 5, 3, 4]) // returns "NO"
    /// </code>
    /// </example>
    public static string Exchange(List<long> lst1, List<long> lst2)
    {
        int oddsToReplace = lst1.Count(x => x % 2 != 0);
        int evensAvailable = lst2.Count(x => x % 2 == 0);
        return evensAvailable >= oddsToReplace ? "YES" : "NO";
    }
}
