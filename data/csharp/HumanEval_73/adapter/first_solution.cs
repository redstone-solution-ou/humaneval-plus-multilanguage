public static class Solution
{
    /// <summary>
    /// Given a list <paramref name="arr"/> of integers, finds the minimum number of elements
    /// that need to be changed to make the list palindromic. A palindromic list is a list that
    /// reads the same backwards and forwards. In one change, you can change one element to any
    /// other element.
    /// </summary>
    /// <param name="arr">The list of integers.</param>
    /// <returns>The minimum number of elements to change.</returns>
    /// <example>
    /// <code>
    /// Solution.SmallestChange([1, 2, 3, 5, 4, 7, 9, 6]) == 4
    /// Solution.SmallestChange([1, 2, 3, 4, 3, 2, 2]) == 1
    /// Solution.SmallestChange([1, 2, 3, 2, 1]) == 0
    /// </code>
    /// </example>
    public static long SmallestChange(IReadOnlyList<long> arr)
    {
        long changes = 0;
        for (int left = 0, right = arr.Count - 1; left < right; left++, right--)
        {
            if (arr[left] != arr[right])
            {
                changes++;
            }
        }

        return changes;
    }
}
