module Solution

open System

/// <summary>
/// Splits a string of words separated by commas or spaces into the list of its words,
/// in their original order.
/// Any run of commas and whitespace characters counts as a single separator, so the
/// result never contains empty words. A string without words gives the empty list.
/// </summary>
/// <example>
/// <code>
/// wordsString "Hi, my name is John" = ["Hi"; "my"; "name"; "is"; "John"]
/// wordsString "One, two, three, four, five, six" = ["One"; "two"; "three"; "four"; "five"; "six"]
/// </code>
/// </example>
let wordsString (s: string) : string list =
    // A null separator array makes Split use every whitespace character.
    s.Replace(',', ' ').Split((null: char[]), StringSplitOptions.RemoveEmptyEntries)
    |> List.ofArray
