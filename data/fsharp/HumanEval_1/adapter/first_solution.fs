module Solution

/// <summary>
/// Splits a string that contains multiple groups of nested parentheses into
/// separate strings, one for each group, and returns them in order.
/// Separate groups are balanced (each open parenthesis is properly closed)
/// and are not nested within each other.
/// Any spaces in the input string are ignored.
/// </summary>
/// <example>
/// <code>
/// separateParenGroups "( ) (( )) (( )( ))"
/// // [ "()"; "(())"; "(()())" ]
/// </code>
/// </example>
let separateParenGroups (parenString: string) : string list =
    let rec loop depth current groups chars =
        match chars with
        | [] -> List.rev groups
        | '(' :: rest -> loop (depth + 1) ('(' :: current) groups rest
        | ')' :: rest ->
            let updated = ')' :: current

            if depth = 1 then
                let group = updated |> List.rev |> List.toArray |> System.String
                loop 0 [] (group :: groups) rest
            else
                loop (depth - 1) updated groups rest
        | _ :: rest -> loop depth current groups rest

    loop 0 [] [] (List.ofSeq parenString)
