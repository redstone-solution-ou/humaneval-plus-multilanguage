module Solution

/// You are given two-dimensional data as a list of rows. It is similar to a
/// matrix, but unlike in a matrix, each row may contain a different number of
/// columns.
///
/// Given lst and an integer x, find every occurrence of x in the data and
/// return the list of its coordinates, [(row1, column1); (row2, column2); ...],
/// where rows and columns are numbered starting with 0.
///
/// Sort the coordinates by row in ascending order. Within the same row, sort
/// the coordinates by column in descending order.
///
/// Examples:
///
///     getRow
///         [ [1L; 2L; 3L; 4L; 5L; 6L]
///           [1L; 2L; 3L; 4L; 1L; 6L]
///           [1L; 2L; 3L; 4L; 5L; 1L] ]
///         1L
///     // returns [(0L, 0L); (1L, 4L); (1L, 0L); (2L, 5L); (2L, 0L)]
///
///     getRow [] 1L
///     // returns []
///
///     getRow [[]; [1L]; [1L; 2L; 3L]] 3L
///     // returns [(2L, 2L)]
let getRow (lst: int64 list list) (x: int64) : (int64 * int64) list =
    lst
    |> List.indexed
    |> List.collect (fun (row, values) ->
        values
        |> List.indexed
        |> List.filter (fun (_, value) -> value = x)
        |> List.map (fun (column, _) -> (int64 row, int64 column))
        |> List.rev)
