module Solution

/// Takes a list l and returns a list l' such that l' is identical to l at the
/// odd indices, while its values at the even indices are equal to the values
/// at the even indices of l, but sorted in ascending order.
/// Indices start at 0.
///
/// Examples:
///   sortEven [1L; 2L; 3L] = [1L; 2L; 3L]
///   sortEven [5L; 6L; 3L; 4L] = [3L; 6L; 5L; 4L]
let sortEven (l: int64 list) : int64 list =
    let sortedEvens =
        l
        |> List.indexed
        |> List.filter (fun (i, _) -> i % 2 = 0)
        |> List.map snd
        |> List.sort
        |> List.toArray

    l |> List.mapi (fun i x -> if i % 2 = 0 then sortedEvens[i / 2] else x)
