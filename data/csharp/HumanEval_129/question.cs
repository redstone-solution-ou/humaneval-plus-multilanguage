public static class Solution
{
    /// <summary>
    /// Finds the minimum path of length <paramref name="k"/> in a square grid.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The grid has N rows and N columns (N >= 2), and each cell contains a value.
    /// Every integer in the range [1, N * N] inclusive appears exactly once on the
    /// cells of the grid.
    /// </para>
    /// <para>
    /// You can start from any cell, and in each step you can move to any of the
    /// neighbor cells, in other words, to a cell that shares an edge with your
    /// current cell. You cannot go off the grid. A path of length k means visiting
    /// exactly k cells (not necessarily distinct).
    /// </para>
    /// <para>
    /// A path A (of length k) is considered less than a path B (of length k) if,
    /// after making the ordered arrays of the values on the cells that A and B go
    /// through (let's call them a and b), a is lexicographically less than b. In
    /// other words, there exists an index i (0 &lt;= i &lt; k) such that
    /// a[i] &lt; b[i], and for any j (0 &lt;= j &lt; i) we have a[j] == b[j].
    /// </para>
    /// <para>It is guaranteed that the answer is unique.</para>
    /// </remarks>
    /// <param name="grid">The square grid, as an array of rows.</param>
    /// <param name="k">The length of the path, a positive integer.</param>
    /// <returns>
    /// The ordered array of the values on the cells that the minimum path goes through.
    /// </returns>
    /// <example>
    /// <code>
    /// MinPath([[1, 2, 3], [4, 5, 6], [7, 8, 9]], 3) // returns [1, 2, 1]
    /// MinPath([[5, 9, 3], [4, 1, 6], [7, 8, 2]], 1) // returns [1]
    /// </code>
    /// </example>
    public static long[] MinPath(long[][] grid, long k)
    {
        throw new NotImplementedException();
    }
}
