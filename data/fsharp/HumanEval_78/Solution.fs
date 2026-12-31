module Solution

let private isPrimeDigit (digit: char) : bool =
    match digit with
    | '2' | '3' | '5' | '7' | 'B' | 'D' -> true
    | _ -> false

/// <summary>
/// Counts the hexadecimal digits of <paramref name="num"/> that are prime numbers.
/// </summary>
/// <remarks>
/// A prime number is a natural number greater than 1 that is not a product of two
/// smaller natural numbers: 2, 3, 5, 7, 11, 13, 17, ...
///
/// The hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F, so the
/// digits to count are 2, 3, 5, 7, B (decimal 11) and D (decimal 13).
///
/// The input is always a correct hexadecimal number or the empty string, and the
/// letters A, B, C, D, E, F are always uppercase.
/// </remarks>
/// <example>
/// <code>
/// hexKey "AB"               // 1L
/// hexKey "1077E"            // 2L
/// hexKey "ABED1A33"         // 4L
/// hexKey "123456789ABCDEF0" // 6L
/// hexKey "2020"             // 2L
/// </code>
/// </example>
let hexKey (num: string) : int64 =
    num |> Seq.filter isPrimeDigit |> Seq.length |> int64
