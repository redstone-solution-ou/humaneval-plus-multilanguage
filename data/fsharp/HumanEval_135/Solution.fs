module Solution

/// Returns the largest index (zero-based) of an element which is not greater
/// than or equal to the element immediately preceding it. If no such element
/// exists, returns -1L. The given list will not contain duplicate values.
///
/// Examples:
///
///     canArrange [1.0; 2.0; 4.0; 3.0; 5.0] = 3L
///     canArrange [1.0; 2.0; 3.0] = -1L
let canArrange (numbers: float list) : int64 =
    numbers
    |> List.pairwise
    |> List.tryFindIndexBack (fun (previous, current) -> not (current >= previous))
    |> function
        | Some i -> int64 i + 1L
        | None -> -1L
