module Solution

/// <summary>
/// Returns the sum of the magnitudes of the integers in <c>arr</c>, multiplied by
/// the product of the signs of all its numbers. The sign of a number is 1L, -1L or 0L.
/// Returns <c>None</c> when <c>arr</c> is empty.
/// </summary>
/// <example>
/// <code>
/// prodSigns [ 1L; 2L; 2L; -4L ] = Some -9L
/// prodSigns [ 0L; 1L ] = Some 0L
/// prodSigns [] = None
/// </code>
/// </example>
let prodSigns (arr: int64 list) : int64 option =
    match arr with
    | [] -> None
    | _ ->
        let magnitude = arr |> List.sumBy (fun x -> abs x)
        let signProduct = arr |> List.fold (fun acc x -> acc * int64 (sign x)) 1L
        Some(magnitude * signProduct)
