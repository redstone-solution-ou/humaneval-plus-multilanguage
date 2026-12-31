module Solution

/// <summary>
/// Given a list of numbers, returns whether or not they are sorted
/// in ascending order. If the list has more than 1 duplicate of the same
/// number, returns false. Assume no negative numbers and only integers.
/// </summary>
/// <example>
/// <code>
/// isSorted [5L] // true
/// isSorted [1L; 2L; 3L; 4L; 5L] // true
/// isSorted [1L; 3L; 2L; 4L; 5L] // false
/// isSorted [1L; 2L; 3L; 4L; 5L; 6L] // true
/// isSorted [1L; 2L; 3L; 4L; 5L; 6L; 7L] // true
/// isSorted [1L; 3L; 2L; 4L; 5L; 6L; 7L] // false
/// isSorted [1L; 2L; 2L; 3L; 3L; 4L] // true
/// isSorted [1L; 2L; 2L; 2L; 3L; 4L] // false
/// </code>
/// </example>
let isSorted (lst: int64 list) : bool =
    let ascending = lst |> List.pairwise |> List.forall (fun (a, b) -> a <= b)
    let atMostTwice = lst |> List.countBy id |> List.forall (fun (_, n) -> n <= 2)
    ascending && atMostTwice
