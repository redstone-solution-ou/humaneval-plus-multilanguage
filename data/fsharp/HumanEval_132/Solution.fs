module Solution

/// <summary>
/// Takes a string that contains only square brackets.
/// Returns true if and only if there is a valid subsequence of brackets
/// where at least one bracket in the subsequence is nested.
/// </summary>
/// <example>
/// <code>
/// isNested "[[]]"            // true
/// isNested "[]]]]]]][[[[[]"  // false
/// isNested "[][]"            // false
/// isNested "[]"              // false
/// isNested "[[][]]"          // true
/// isNested "[[]][["          // true
/// </code>
/// </example>
let isNested (brackets: string) : bool =
    // A subsequence need not be contiguous. A nested valid subsequence exists
    // exactly when "[[]]" is a subsequence: two opening brackets, then two
    // closing brackets after the second one.
    let first = brackets.IndexOf '['
    let second = if first < 0 then -1 else brackets.IndexOf('[', first + 1)

    if second < 0 then
        false
    else
        let closing = brackets.Substring(second + 1) |> Seq.filter (fun ch -> ch = ']') |> Seq.length
        closing >= 2
