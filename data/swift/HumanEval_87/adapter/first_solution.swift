/// You are given two-dimensional data as a nested array. It is similar to a
/// matrix, but unlike in a matrix, each row may contain a different number of
/// columns.
///
/// Given `lst` and an integer `x`, find all the integers equal to `x` in `lst`,
/// and return an array of tuples, `[(x1, y1), (x2, y2), ...]`, such that each
/// tuple is a coordinate `(row, column)`, with indices starting at 0.
///
/// Sort the coordinates first by row in ascending order. Within the same row,
/// sort the coordinates by column in descending order.
///
/// Examples:
///
///     getRow([
///         [1, 2, 3, 4, 5, 6],
///         [1, 2, 3, 4, 1, 6],
///         [1, 2, 3, 4, 5, 1]
///     ], 1) // [(0, 0), (1, 4), (1, 0), (2, 5), (2, 0)]
///     getRow([], 1) // []
///     getRow([[], [1], [1, 2, 3]], 3) // [(2, 2)]
func getRow(_ lst: [[Int]], _ x: Int) -> [(Int, Int)] {
    var coordinates: [(Int, Int)] = []
    for (rowIndex, row) in lst.enumerated() {
        for columnIndex in row.indices.reversed() where row[columnIndex] == x {
            coordinates.append((rowIndex, columnIndex))
        }
    }
    return coordinates
}
