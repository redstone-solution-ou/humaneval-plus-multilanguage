module Solution

/// Given a list arr of integers and an integer k, returns a list of length k
/// with the k largest numbers of arr, sorted in ascending order.
///
/// Example 1:
///
///     maximum [-3L; -4L; 5L] 3L = [-4L; -3L; 5L]
///
/// Example 2:
///
///     maximum [4L; -4L; 4L] 2L = [4L; 4L]
///
/// Example 3:
///
///     maximum [-3L; 2L; 1L; 2L; -1L; -2L; 1L] 1L = [2L]
///
/// Notes:
///     1. The length of arr is between 1 and 1000, inclusive.
///     2. The elements of arr are between -1000 and 1000, inclusive.
///     3. k is between 0 and the length of arr, inclusive.
let maximum (arr: int64 list) (k: int64) : int64 list =
    arr
    |> List.sortDescending
    |> List.truncate (int k)
    |> List.rev
