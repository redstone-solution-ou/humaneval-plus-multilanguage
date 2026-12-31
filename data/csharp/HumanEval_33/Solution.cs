public static class Solution
{
    /// <summary>
    /// Takes a list <paramref name="l"/> and returns a new list that is identical to
    /// <paramref name="l"/> at the indices that are not divisible by three, while its values
    /// at the indices that are divisible by three are equal to the values at the corresponding
    /// indices of <paramref name="l"/>, but sorted in ascending order.
    /// </summary>
    /// <example>
    /// <code>
    /// SortThird([1, 2, 3])             // returns [1, 2, 3]
    /// SortThird([5, 6, 3, 4, 8, 9, 2]) // returns [2, 6, 3, 4, 8, 9, 5]
    /// </code>
    /// </example>
    public static List<long> SortThird(List<long> l)
    {
        var thirds = new List<long>();
        for (int i = 0; i < l.Count; i += 3)
        {
            thirds.Add(l[i]);
        }
        thirds.Sort();

        var result = new List<long>(l);
        for (int i = 0; i < thirds.Count; i++)
        {
            result[3 * i] = thirds[i];
        }
        return result;
    }
}
