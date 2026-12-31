module Solution

/// <summary>
/// From a list of integers, removes all elements that occur more than once.
/// The order of the elements left is the same as in the input.
/// </summary>
/// <example>
/// <code>
/// removeDuplicates [1L; 2L; 3L; 2L; 4L] // [1L; 3L; 4L]
/// </code>
/// </example>
let removeDuplicates (numbers: int64 list) : int64 list =
    let counts = numbers |> List.countBy id |> Map.ofList
    numbers |> List.filter (fun n -> counts[n] = 1)
