module Solution

/// You are given a list of integers.
/// Returns the 2nd smallest distinct element of the list,
/// or None if there is no such element.
///
/// Examples:
///   nextSmallest [1L; 2L; 3L; 4L; 5L] = Some 2L
///   nextSmallest [5L; 1L; 4L; 3L; 2L] = Some 2L
///   nextSmallest [] = None
///   nextSmallest [1L; 1L] = None
let nextSmallest (lst: int64 list) : int64 option =
    lst
    |> List.distinct
    |> List.sort
    |> List.tryItem 1
