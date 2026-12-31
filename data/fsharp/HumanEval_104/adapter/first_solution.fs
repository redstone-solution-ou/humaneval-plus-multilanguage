module Solution

/// Returns true when every decimal digit of the positive integer n is odd.
let rec private allDigitsOdd (n: int64) : bool =
    if n % 2L = 0L then false
    elif n < 10L then true
    else allDigitsOdd (n / 10L)

/// <summary>
/// Given a list of positive integers <c>x</c>, returns a sorted list of all
/// the elements that do not have any even digit.
/// </summary>
/// <remarks>
/// The returned list is sorted in increasing order.
/// </remarks>
/// <example>
/// <code>
/// uniqueDigits [15L; 33L; 1422L; 1L] // [1L; 15L; 33L]
/// uniqueDigits [152L; 323L; 1422L; 10L] // []
/// </code>
/// </example>
let uniqueDigits (x: int64 list) : int64 list =
    x |> List.filter allDigitsOdd |> List.sort
