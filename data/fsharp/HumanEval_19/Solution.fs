module Solution

let private digitWords =
    [ "zero"; "one"; "two"; "three"; "four"; "five"; "six"; "seven"; "eight"; "nine" ]

let private digitValues =
    digitWords |> List.mapi (fun value word -> word, value) |> Map.ofList

/// <summary>
/// Sorts a space-delimited string of number words from smallest to largest.
/// </summary>
/// <remarks>
/// The valid words are "zero", "one", "two", "three", "four", "five", "six",
/// "seven", "eight" and "nine". The result is the string of the same words,
/// sorted by their numeric value and separated by single spaces.
/// An empty string gives an empty string.
/// </remarks>
/// <example>
/// <code>
/// sortNumbers "three one five" // "one three five"
/// </code>
/// </example>
let sortNumbers (numbers: string) : string =
    numbers.Split(' ')
    |> Array.filter (fun word -> word <> "")
    |> Array.sortBy (fun word -> Map.find word digitValues)
    |> String.concat " "
