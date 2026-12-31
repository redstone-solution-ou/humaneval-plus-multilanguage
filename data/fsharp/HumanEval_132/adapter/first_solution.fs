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
    // A nested valid subsequence exists exactly when "[[]]" is a subsequence.
    let pattern = "[[]]"

    let matched =
        brackets
        |> Seq.fold
            (fun count bracket ->
                if count < pattern.Length && bracket = pattern.[count] then
                    count + 1
                else
                    count)
            0

    matched = pattern.Length
