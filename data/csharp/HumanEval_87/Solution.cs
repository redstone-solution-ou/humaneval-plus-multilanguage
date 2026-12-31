public static class Solution
{
    /// <summary>
    /// You are given two-dimensional data as nested lists. It is similar to a matrix,
    /// but unlike in a matrix, each row may contain a different number of columns.
    /// Given <paramref name="lst"/> and an integer <paramref name="x"/>, find every occurrence
    /// of <paramref name="x"/> in the data, and return a list of tuples
    /// [(row1, column1), (row2, column2), ...] such that each tuple is a coordinate
    /// (row, column), with both indices starting at 0.
    /// Sort the coordinates by row in ascending order.
    /// Within the same row, sort the coordinates by column in descending order.
    /// </summary>
    /// <param name="lst">The rows of the data; rows may be empty and may differ in length.</param>
    /// <param name="x">The value to find.</param>
    /// <returns>The sorted coordinates of all occurrences, or an empty list if there are none.</returns>
    /// <example>
    /// <code>
    /// Solution.GetRow([
    ///     [1, 2, 3, 4, 5, 6],
    ///     [1, 2, 3, 4, 1, 6],
    ///     [1, 2, 3, 4, 5, 1]
    /// ], 1)                                       // [(0, 0), (1, 4), (1, 0), (2, 5), (2, 0)]
    /// Solution.GetRow([], 1)                      // []
    /// Solution.GetRow([[], [1], [1, 2, 3]], 3)    // [(2, 2)]
    /// </code>
    /// </example>
    public static List<(long Row, long Column)> GetRow(List<List<long>> lst, long x)
    {
        var coordinates = new List<(long Row, long Column)>();
        for (int row = 0; row < lst.Count; row++)
        {
            for (int column = lst[row].Count - 1; column >= 0; column--)
            {
                if (lst[row][column] == x)
                {
                    coordinates.Add((row, column));
                }
            }
        }
        return coordinates;
    }
}
