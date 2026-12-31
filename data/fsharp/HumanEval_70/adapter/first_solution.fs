module Solution

/// <summary>
/// Given a list of integers, returns the list in strange order.
/// Strange sorting is when you start with the minimum value,
/// then the maximum of the remaining integers, then the minimum, and so on.
/// </summary>
/// <example>
/// <code>
/// strangeSortList [1L; 2L; 3L; 4L] = [1L; 4L; 2L; 3L]
/// strangeSortList [5L; 5L; 5L; 5L] = [5L; 5L; 5L; 5L]
/// strangeSortList [] = []
/// </code>
/// </example>
let strangeSortList (lst: int64 list) : int64 list =
    let sorted = lst |> List.sort |> List.toArray
    let n = sorted.Length
    List.init n (fun i ->
        if i % 2 = 0 then sorted.[i / 2]
        else sorted.[n - 1 - i / 2])
