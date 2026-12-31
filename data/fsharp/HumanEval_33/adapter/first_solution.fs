module Solution

/// <summary>
/// Returns a list that is identical to <c>xs</c> at the indices that are not
/// divisible by three, while its values at the indices that are divisible by
/// three are the values of <c>xs</c> at those same indices, but sorted in
/// ascending order. Indices start at 0.
/// </summary>
/// <example>
/// <code>
/// sortThird [1L; 2L; 3L] // [1L; 2L; 3L]
/// sortThird [5L; 6L; 3L; 4L; 8L; 9L; 2L] // [2L; 6L; 3L; 4L; 8L; 9L; 5L]
/// </code>
/// </example>
let sortThird (xs: int64 list) : int64 list =
    let sortedThirds =
        xs
        |> List.indexed
        |> List.filter (fun (i, _) -> i % 3 = 0)
        |> List.map snd
        |> List.sort
        |> List.toArray

    xs
    |> List.mapi (fun i x -> if i % 3 = 0 then sortedThirds[i / 3] else x)
