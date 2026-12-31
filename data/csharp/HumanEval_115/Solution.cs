public static class Solution
{
    /// <summary>
    /// You are given a rectangular grid of wells. Each row represents a single well,
    /// and each 1 in a row represents a single unit of water.
    /// Each well has a corresponding bucket that can be used to extract water from it,
    /// and all buckets have the same capacity.
    /// Your task is to use the buckets to empty the wells.
    /// </summary>
    /// <param name="grid">The wells, one per row; each cell is 0 or 1.</param>
    /// <param name="capacity">The capacity of each bucket.</param>
    /// <returns>The number of times you need to lower the buckets.</returns>
    /// <remarks>
    /// Constraints:
    /// <list type="bullet">
    /// <item><description>all wells have the same length</description></item>
    /// <item><description>1 &lt;= grid.Length &lt;= 100</description></item>
    /// <item><description>1 &lt;= grid[i].Length &lt;= 100</description></item>
    /// <item><description>grid[i][j] is 0 or 1</description></item>
    /// <item><description>1 &lt;= capacity &lt;= 10</description></item>
    /// </list>
    /// </remarks>
    /// <example>
    /// <code>
    /// MaxFill([[0, 0, 1, 0], [0, 1, 0, 0], [1, 1, 1, 1]], 1)                // returns 6
    /// MaxFill([[0, 0, 1, 1], [0, 0, 0, 0], [1, 1, 1, 1], [0, 1, 1, 1]], 2)  // returns 5
    /// MaxFill([[0, 0, 0], [0, 0, 0]], 5)                                    // returns 0
    /// </code>
    /// </example>
    public static long MaxFill(long[][] grid, long capacity)
    {
        return grid.Sum(well => (well.Sum() + capacity - 1) / capacity);
    }
}
