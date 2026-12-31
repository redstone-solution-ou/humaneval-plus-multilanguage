module Solution

/// Sum of the decimal digits of a number, where the leading digit
/// of a negative number carries the sign: -12L gives -1 + 2 = 1.
let private digitSum (number: int64) : int64 =
    let rec loop acc n =
        if n > -10L && n < 10L then acc + n
        else loop (acc + abs (n % 10L)) (n / 10L)
    loop 0L number

/// Sorts the given list of integers in ascending order
/// according to the sum of their digits.
///
/// Note: if there are several items with the same sum of digits,
/// order them based on their index in the original list.
///
/// For example:
/// > orderByPoints [1L; 11L; -1L; -11L; -12L]
/// [-1L; -11L; 1L; -12L; 11L]
/// > orderByPoints []
/// []
let orderByPoints (nums: int64 list) : int64 list =
    // List.sortBy is stable, so ties keep their original order.
    nums |> List.sortBy digitSum
