module Solution

/// A number that is either an integer or a floating-point value.
type Number =
    | Int of int64
    | Float of float

/// Given a list of numbers, returns the sum of the squares of the numbers
/// in the list that are odd. Ignores numbers that are negative or not integers.
/// Every Float value counts as a non-integer, even when it has no
/// fractional part (for example, Float 3.0 is ignored).
///
/// Examples:
///   doubleTheDifference [Int 1L; Int 3L; Int 2L; Int 0L] = 10L  (1 + 9 + 0 + 0)
///   doubleTheDifference [Int -1L; Int -2L; Int 0L] = 0L
///   doubleTheDifference [Int 9L; Int -2L] = 81L
///   doubleTheDifference [Int 0L] = 0L
///
/// If the input list is empty, returns 0L.
let doubleTheDifference (numbers: Number list) : int64 =
    numbers
    |> List.sumBy (function
        | Int n when n > 0L && n % 2L <> 0L -> n * n
        | _ -> 0L)
