module Solution

/// Checks that all parentheses of the string are balanced.
let private isGood (s: string) : bool =
    let rec loop i depth =
        if depth < 0 then false
        elif i = s.Length then depth = 0
        elif s[i] = '(' then loop (i + 1) (depth + 1)
        else loop (i + 1) (depth - 1)

    loop 0 0

/// You are given a list of two strings, both of which consist only of open
/// parentheses '(' and close parentheses ')'.
/// Check whether it is possible to concatenate the two strings in some order
/// so that the resulting string is good.
/// A string is good if and only if all of its parentheses are balanced.
/// For example, the string "(())()" is good, while the string "())" is not.
/// Return "Yes" if there is a way to make a good string, and "No" otherwise.
///
/// Examples:
///
///     matchParens [ "()("; ")" ] = "Yes"
///     matchParens [ ")"; ")" ] = "No"
let matchParens (parts: string list) : string =
    match parts with
    | [ a; b ] -> if isGood (a + b) || isGood (b + a) then "Yes" else "No"
    | _ -> invalidArg (nameof parts) "expected a list of exactly two strings"
