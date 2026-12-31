public static class Solution
{
    /// <summary>
    /// Determines whether an array of randomly ordered integers can be sorted in
    /// non-decreasing order by performing only right shift operations on it, any
    /// number of times (including zero).
    /// </summary>
    /// <remarks>
    /// One right shift operation moves every element of the array by one position
    /// to the right. The last element of the array moves to the starting position,
    /// i.e. index 0.
    /// </remarks>
    /// <param name="arr">The array to examine. Its elements are guaranteed to be unique.</param>
    /// <returns>
    /// <c>true</c> if the sorted array can be obtained with the operation above, or if
    /// the array is empty; otherwise, <c>false</c>.
    /// </returns>
    /// <example>
    /// <code>
    /// MoveOneBall([3, 4, 5, 1, 2]) // returns true
    /// </code>
    /// Explanation: after 2 right shift operations, the array is in non-decreasing order.
    /// <code>
    /// MoveOneBall([3, 5, 4, 1, 2]) // returns false
    /// </code>
    /// Explanation: no number of right shift operations puts the array in
    /// non-decreasing order.
    /// </example>
    public static bool MoveOneBall(long[] arr)
    {
        // A rotation of a sorted array has at most one descent, counted circularly.
        int descents = 0;
        for (int i = 0; i < arr.Length; i++)
        {
            if (arr[i] > arr[(i + 1) % arr.Length])
            {
                descents++;
            }
        }

        return descents <= 1;
    }
}
