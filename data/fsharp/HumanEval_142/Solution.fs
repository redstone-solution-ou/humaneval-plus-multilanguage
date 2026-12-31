module Solution

/// Transforms each entry of a list of integers according to its zero-based index,
/// then returns the sum of all the resulting entries:
///
/// - if the index is a multiple of 3, the entry is squared;
/// - if the index is a multiple of 4 and not a multiple of 3, the entry is cubed;
/// - otherwise, the entry is left unchanged.
///
/// The sum is a bigint, because the squares and the cubes can exceed the range of int64.
///
/// Examples:
///
///     sumSquares [1L; 2L; 3L] = 6I
///     sumSquares [] = 0I
///     sumSquares [-1L; -5L; 2L; -1L; -5L] = -126I
let sumSquares (numbers: int64 list) : bigint =
    numbers
    |> List.mapi (fun i x ->
        let n = bigint x
        if i % 3 = 0 then n * n
        elif i % 4 = 0 then n * n * n
        else n)
    |> List.sum
