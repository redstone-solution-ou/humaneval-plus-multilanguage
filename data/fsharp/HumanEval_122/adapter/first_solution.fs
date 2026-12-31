module Solution

/// <summary>
/// Given a non-empty list of integers <c>arr</c> and an integer <c>k</c>, returns
/// the sum of the elements with at most two digits from the first <c>k</c> elements of <c>arr</c>.
/// The minus sign of a negative number does not count as a digit.
/// </summary>
/// <remarks>
/// Constraints:
///   1. 1 &lt;= List.length arr &lt;= 100
///   2. 1 &lt;= k &lt;= List.length arr
/// </remarks>
/// <example>
/// <code>
/// addElements [111L; 21L; 3L; 4000L; 5L; 6L; 7L; 8L; 9L] 4L // 24L, the sum of 21L + 3L
/// </code>
/// </example>
let addElements (arr: int64 list) (k: int64) : int64 =
    arr
    |> List.truncate (int k)
    |> List.filter (fun x -> x > -100L && x < 100L)
    |> List.sum
