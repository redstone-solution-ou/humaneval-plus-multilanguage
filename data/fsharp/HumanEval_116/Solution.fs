module Solution

/// Counts the ones in the binary representation of the absolute value of n.
let private countOnes (n: int64) : int =
    let magnitude = if n < 0L then uint64 (-n) else uint64 n
    System.Numerics.BitOperations.PopCount(magnitude)

/// <summary>
/// Sorts a list of integers in ascending order of the number of ones in
/// their binary representation. Integers with the same number of ones are
/// sorted by their value, in ascending order.
///
/// For a negative integer, count the ones in the binary representation of its
/// absolute value: for example, -5L has two ones, as 5L (binary 101) does.
/// </summary>
/// <example>
/// <code>
/// sortArray [1L; 5L; 2L; 3L; 4L] = [1L; 2L; 4L; 3L; 5L]
/// sortArray [-2L; -3L; -4L; -5L; -6L] = [-4L; -2L; -6L; -5L; -3L]
/// sortArray [1L; 0L; 2L; 3L; 4L] = [0L; 1L; 2L; 4L; 3L]
/// </code>
/// </example>
let sortArray (arr: int64 list) : int64 list =
    arr |> List.sortBy (fun n -> (countOnes n, n))
