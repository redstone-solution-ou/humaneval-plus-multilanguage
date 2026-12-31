module Solution

/// <summary>
/// Performs a binary XOR on two strings of equal length, <c>a</c> and <c>b</c>,
/// that consist only of the characters '0' and '1'.
/// Returns the result as a string of the same form.
/// </summary>
/// <example>
/// <code>
/// stringXor "010" "110" // "100"
/// </code>
/// </example>
let stringXor (a: string) (b: string) : string =
    Seq.map2 (fun x y -> if x = y then '0' else '1') a b
    |> Seq.toArray
    |> System.String
