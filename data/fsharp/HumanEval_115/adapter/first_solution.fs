module Solution

/// <summary>
/// You are given a rectangular grid of wells. Each row represents a single well,
/// and each 1 in a row represents a single unit of water.
/// Each well has a corresponding bucket that can be used to extract water from it,
/// and all buckets have the same capacity.
/// Your task is to use the buckets to empty the wells.
/// Return the number of times you need to lower the buckets.
/// </summary>
/// <remarks>
/// Constraints:
///   * all wells have the same length
///   * 1 &lt;= number of wells &lt;= 10^2
///   * 1 &lt;= length of each well &lt;= 10^2
///   * each element of the grid is 0L or 1L
///   * 1 &lt;= capacity &lt;= 10
/// </remarks>
/// <example>
/// <code>
/// maxFill [ [ 0L; 0L; 1L; 0L ]; [ 0L; 1L; 0L; 0L ]; [ 1L; 1L; 1L; 1L ] ] 1L
/// // returns 6L
///
/// maxFill [ [ 0L; 0L; 1L; 1L ]; [ 0L; 0L; 0L; 0L ]; [ 1L; 1L; 1L; 1L ]; [ 0L; 1L; 1L; 1L ] ] 2L
/// // returns 5L
///
/// maxFill [ [ 0L; 0L; 0L ]; [ 0L; 0L; 0L ] ] 5L
/// // returns 0L
/// </code>
/// </example>
let maxFill (grid: int64 list list) (capacity: int64) : int64 =
    grid
    |> List.sumBy (fun well -> (List.sum well + capacity - 1L) / capacity)
