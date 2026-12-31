module Solution

/// <summary>
/// Determines whether a string of '(' and ')' characters is correctly bracketed:
/// every opening bracket has a corresponding closing bracket after it, and
/// every closing bracket has a corresponding opening bracket before it.
/// </summary>
/// <param name="brackets">A string that consists of '(' and ')'.</param>
/// <returns>true if the brackets are balanced, false otherwise.</returns>
/// <example>
/// <code>
/// correctBracketing "("       // false
/// correctBracketing "()"      // true
/// correctBracketing "(()())"  // true
/// correctBracketing ")(()"    // false
/// </code>
/// </example>
let correctBracketing (brackets: string) : bool =
    let rec loop index depth =
        if index = brackets.Length then
            depth = 0
        else
            match brackets.[index] with
            | '(' -> loop (index + 1) (depth + 1)
            | ')' when depth = 0 -> false
            | ')' -> loop (index + 1) (depth - 1)
            | _ -> loop (index + 1) depth

    loop 0 0
