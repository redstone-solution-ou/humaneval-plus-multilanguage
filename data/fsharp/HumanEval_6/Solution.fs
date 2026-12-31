module Solution

open System

/// Returns the deepest level of nesting in a single group of parentheses.
let private maxDepth (group: string) : int64 =
    group
    |> Seq.scan
        (fun depth ch ->
            match ch with
            | '(' -> depth + 1L
            | ')' -> depth - 1L
            | _ -> depth)
        0L
    |> Seq.max

/// <summary>
/// The input is a string that holds multiple groups of nested parentheses, separated by spaces.
/// For each group, return the deepest level of nesting of its parentheses.
/// For example, <c>(()())</c> has a maximum of two levels of nesting, while <c>((()))</c> has three.
/// </summary>
/// <example>
/// <code>
/// parseNestedParens "(()()) ((())) () ((())()())" // [2L; 3L; 1L; 3L]
/// </code>
/// </example>
let parseNestedParens (parenString: string) : int64 list =
    parenString.Split(' ', StringSplitOptions.RemoveEmptyEntries)
    |> Array.map maxDepth
    |> Array.toList
