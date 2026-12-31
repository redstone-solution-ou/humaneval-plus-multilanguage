module Solution

/// The sum of the digits of a number, where the first digit of a negative number is negative.
let private signedDigitSum (n: bigint) : int64 =
    let digits =
        (bigint.Abs n).ToString()
        |> Seq.map (fun ch -> int64 ch - int64 '0')
        |> Seq.toList

    match digits with
    | first :: rest when n.Sign < 0 -> List.sum rest - first
    | _ -> List.sum digits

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
    numbers
    |> List.filter (fun n -> signedDigitSum n > 0L)
    |> List.length
    |> int64
