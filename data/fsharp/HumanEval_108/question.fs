module Solution

/// Returns the number of elements of the list whose sum of digits is greater than 0.
///
/// If a number is negative, then its first signed digit is negative:
/// for example, -123I has the signed digits -1, 2 and 3.
///
/// Examples:
///
///     countNums [] = 0L
///     countNums [-1I; 11I; -11I] = 1L
///     countNums [1I; 1I; 2I] = 3L
let countNums (numbers: bigint list) : int64 =
    failwith "not implemented"
