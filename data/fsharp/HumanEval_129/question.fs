module Solution

/// Given a grid with N rows and N columns (N >= 2) and a positive integer k,
/// each cell of the grid contains a value. Every integer in the range [1, N * N]
/// inclusive appears exactly once on the cells of the grid.
///
/// Find the minimum path of length k in the grid. You can start from any cell,
/// and in each step you can move to any of the neighbor cells, in other words,
/// to a cell that shares an edge with the current cell.
/// Note that a path of length k means visiting exactly k cells (not
/// necessarily distinct).
/// You CANNOT go off the grid.
///
/// A path A (of length k) is considered less than a path B (of length k) if,
/// after making the ordered lists of the values on the cells that A and B go
/// through (call them lstA and lstB), lstA is lexicographically less than lstB.
/// In other words, there exists an index i (1 <= i <= k) such that
/// lstA[i] < lstB[i], and for any j (1 <= j < i) we have lstA[j] = lstB[j].
/// It is guaranteed that the answer is unique.
///
/// Return the ordered list of the values on the cells that the minimum path
/// goes through.
///
/// Examples:
///
///     minPath [ [1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L; 9L] ] 3L = [1L; 2L; 1L]
///     minPath [ [5L; 9L; 3L]; [4L; 1L; 6L]; [7L; 8L; 2L] ] 1L = [1L]
let minPath (grid: int64 list list) (k: int64) : int64 list =
    failwith "not implemented"
