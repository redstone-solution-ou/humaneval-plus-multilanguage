public static class Solution
{
    /// <summary>
    /// Given an array representing a branch of a tree that has non-negative integer nodes,
    /// your task is to pluck one of the nodes and return it.
    /// The plucked node should be the node with the smallest even value.
    /// If multiple nodes with the same smallest even value are found, return the node that has the smallest index.
    /// </summary>
    /// <param name="arr">
    /// The values of the nodes. The array holds 0 to 10000 nodes, and each value is at least 0.
    /// </param>
    /// <returns>
    /// The plucked node as an array of two items, <c>[smallestValue, itsIndex]</c>,
    /// or an empty array if there are no even values or the given array is empty.
    /// </returns>
    /// <example>
    /// Example 1:
    /// <code>
    /// Solution.Pluck([4, 2, 3]) // returns [2, 1]
    /// </code>
    /// Explanation: 2 has the smallest even value, and 2 has the smallest index.
    ///
    /// Example 2:
    /// <code>
    /// Solution.Pluck([1, 2, 3]) // returns [2, 1]
    /// </code>
    /// Explanation: 2 has the smallest even value, and 2 has the smallest index.
    ///
    /// Example 3:
    /// <code>
    /// Solution.Pluck([]) // returns []
    /// </code>
    ///
    /// Example 4:
    /// <code>
    /// Solution.Pluck([5, 0, 3, 0, 4, 2]) // returns [0, 1]
    /// </code>
    /// Explanation: 0 is the smallest value, but there are two zeros,
    /// so we choose the first zero, which has the smallest index.
    /// </example>
    public static long[] Pluck(long[] arr)
    {
        int best = -1;
        for (int i = 0; i < arr.Length; i++)
        {
            if (arr[i] % 2 == 0 && (best < 0 || arr[i] < arr[best]))
            {
                best = i;
            }
        }

        return best < 0 ? [] : [arr[best], best];
    }
}
