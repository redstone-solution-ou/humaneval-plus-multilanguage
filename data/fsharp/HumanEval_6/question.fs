module Solution

open System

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
    failwith "not implemented"
