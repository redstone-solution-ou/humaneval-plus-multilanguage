module Solution

/// <summary>
/// Given a positive integer <c>n</c>, returns the product of its odd digits.
/// Returns <c>0I</c> if all digits are even.
/// </summary>
/// <example>
/// <code>
/// digits 1I   // 1I
/// digits 4I   // 0I
/// digits 235I // 15I
/// </code>
/// </example>
let digits (n: bigint) : bigint =
    let oddDigits =
        n.ToString()
        |> Seq.map (fun ch -> int ch - int '0')
        |> Seq.filter (fun d -> d % 2 = 1)
        |> Seq.toList

    match oddDigits with
    | [] -> 0I
    | ds -> ds |> List.fold (fun acc d -> acc * bigint d) 1I
