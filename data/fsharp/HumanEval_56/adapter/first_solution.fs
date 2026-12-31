module Solution

/// <summary>
/// Checks a string made of the characters '&lt;' and '&gt;'.
/// Returns true if every opening bracket has a corresponding closing bracket
/// (and every closing bracket matches an earlier opening bracket), and false otherwise.
/// </summary>
/// <example>
/// <code>
/// correctBracketing "&lt;"       // false
/// correctBracketing "&lt;&gt;"      // true
/// correctBracketing "&lt;&lt;&gt;&lt;&gt;&gt;"  // true
/// correctBracketing "&gt;&lt;&lt;&gt;"    // false
/// </code>
/// </example>
let correctBracketing (brackets: string) : bool =
    let rec loop i depth =
        if depth < 0 then false
        elif i = brackets.Length then depth = 0
        else
            match brackets.[i] with
            | '<' -> loop (i + 1) (depth + 1)
            | '>' -> loop (i + 1) (depth - 1)
            | _ -> loop (i + 1) depth
    loop 0 0
