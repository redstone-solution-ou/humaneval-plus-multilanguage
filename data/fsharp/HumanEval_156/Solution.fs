module Solution

let private numerals: (int64 * string) list =
    [ 1000L, "m"
      900L, "cm"
      500L, "d"
      400L, "cd"
      100L, "c"
      90L, "xc"
      50L, "l"
      40L, "xl"
      10L, "x"
      9L, "ix"
      5L, "v"
      4L, "iv"
      1L, "i" ]

/// <summary>
/// Given a positive integer, returns its Roman numeral equivalent as a
/// lowercase string.
/// </summary>
/// <remarks>
/// Restrictions: 1 &lt;= number &lt;= 1000
/// </remarks>
/// <example>
/// <code>
/// intToMiniRoman 19L  // "xix"
/// intToMiniRoman 152L // "clii"
/// intToMiniRoman 426L // "cdxxvi"
/// </code>
/// </example>
let intToMiniRoman (number: int64) : string =
    let rec loop (remaining: int64) (table: (int64 * string) list) (parts: string list) =
        match table with
        | [] -> parts |> List.rev |> String.concat ""
        | (value, symbol) :: _ when remaining >= value ->
            loop (remaining - value) table (symbol :: parts)
        | _ :: rest -> loop remaining rest parts

    loop number numerals []
