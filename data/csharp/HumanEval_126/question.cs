public static class Solution
{
    /// <summary>
    /// Determines whether a list of numbers is sorted in ascending order.
    /// If the list has more than one duplicate of the same number (that is, a number
    /// that appears three or more times), the result is <c>false</c>.
    /// </summary>
    /// <param name="numbers">The numbers to check. All of them are non-negative integers.</param>
    /// <returns>
    /// <c>true</c> if the numbers are in ascending order and no number has more than
    /// one duplicate; otherwise, <c>false</c>.
    /// </returns>
    /// <example>
    /// <code>
    /// Solution.IsSorted([5])                   // true
    /// Solution.IsSorted([1, 2, 3, 4, 5])       // true
    /// Solution.IsSorted([1, 3, 2, 4, 5])       // false
    /// Solution.IsSorted([1, 2, 3, 4, 5, 6])    // true
    /// Solution.IsSorted([1, 2, 3, 4, 5, 6, 7]) // true
    /// Solution.IsSorted([1, 3, 2, 4, 5, 6, 7]) // false
    /// Solution.IsSorted([1, 2, 2, 3, 3, 4])    // true
    /// Solution.IsSorted([1, 2, 2, 2, 3, 4])    // false
    /// </code>
    /// </example>
    public static bool IsSorted(IReadOnlyList<long> numbers)
    {
        throw new NotImplementedException();
    }
}
