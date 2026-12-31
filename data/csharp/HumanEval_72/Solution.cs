public static class Solution
{
    /// <summary>
    /// Determines whether the object <paramref name="q"/> will fly.
    /// The object flies if it is balanced (the list is a palindrome) and the sum of its
    /// elements is less than or equal to the maximum possible weight <paramref name="w"/>.
    /// </summary>
    /// <param name="q">The elements of the object.</param>
    /// <param name="w">The maximum possible weight.</param>
    /// <returns><c>true</c> if the object will fly; otherwise, <c>false</c>.</returns>
    /// <example>
    /// <code>
    /// Solution.WillItFly([1, 2], 5)    // false
    /// // 1+2 is less than the maximum possible weight, but it's unbalanced.
    ///
    /// Solution.WillItFly([3, 2, 3], 1) // false
    /// // It's balanced, but 3+2+3 is more than the maximum possible weight.
    ///
    /// Solution.WillItFly([3, 2, 3], 9) // true
    /// // 3+2+3 is less than the maximum possible weight, and it's balanced.
    ///
    /// Solution.WillItFly([3], 5)       // true
    /// // 3 is less than the maximum possible weight, and it's balanced.
    /// </code>
    /// </example>
    public static bool WillItFly(IReadOnlyList<double> q, double w)
    {
        for (int i = 0, j = q.Count - 1; i < j; i++, j--)
        {
            if (q[i] != q[j])
            {
                return false;
            }
        }

        return q.Sum() <= w;
    }
}
