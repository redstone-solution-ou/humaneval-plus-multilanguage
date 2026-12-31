module Solution

/// <summary>
/// Converts the non-negative integer <c>x</c> to the numerical base <c>radix</c>,
/// and returns the string representation of the result.
/// The base is at least 2 and less than 10.
/// </summary>
/// <example>
/// <code>
/// changeBase 8L 3L // "22"
/// changeBase 8L 2L // "1000"
/// changeBase 7L 2L // "111"
/// </code>
/// </example>
let changeBase (x: int64) (radix: int64) : string =
    let rec digits (n: int64) (acc: string list) : string list =
        let acc = string (n % radix) :: acc
        if n < radix then acc else digits (n / radix) acc

    digits x [] |> String.concat ""
