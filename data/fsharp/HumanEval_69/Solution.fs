module Solution

/// You are given a non-empty list of positive integers. Return the greatest integer
/// that is greater than zero and whose frequency is greater than or equal to
/// the value of the integer itself.
/// The frequency of an integer is the number of times it appears in the list.
/// If no such value exists, return -1L.
///
/// Examples:
///
///     search [4L; 1L; 2L; 2L; 3L; 1L] = 2L
///     search [1L; 2L; 2L; 3L; 3L; 3L; 4L; 4L; 4L] = 3L
///     search [5L; 5L; 4L; 4L; 4L] = -1L
let search (numbers: int64 list) : int64 =
    numbers
    |> List.countBy id
    |> List.filter (fun (value, count) -> value > 0L && int64 count >= value)
    |> List.map fst
    |> List.fold max (-1L)
