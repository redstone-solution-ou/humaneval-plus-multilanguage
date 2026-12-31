module Solution

/// <summary>
/// Given an integer, returns a tuple that has the number of even and odd
/// decimal digits, respectively. The sign of the integer is ignored.
/// </summary>
/// <example>
/// <code>
/// evenOddCount -12I // (1L, 1L)
/// evenOddCount 123I // (1L, 2L)
/// </code>
/// </example>
let evenOddCount (num: bigint) : int64 * int64 =
    let digits = (abs num).ToString()

    let evens =
        digits
        |> Seq.filter (fun d -> (int d - int '0') % 2 = 0)
        |> Seq.length

    int64 evens, int64 (digits.Length - evens)
