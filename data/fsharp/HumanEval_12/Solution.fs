module Solution

/// Number of Unicode code points of a string.
let private codePointCount (s: string) : int =
    let mutable count = 0

    for _ in s.EnumerateRunes() do
        count <- count + 1

    count

/// Returns the longest string of a list of strings.
/// If several strings share the greatest length, returns the first of them.
/// Returns None if the list is empty.
///
/// The length of a string is its number of Unicode code points,
/// not its number of bytes or UTF-16 units (so it can differ from String.length).
///
/// Examples:
///   longest [] = None
///   longest [ "a"; "b"; "c" ] = Some "a"
///   longest [ "a"; "bb"; "ccc" ] = Some "ccc"
let longest (strings: string list) : string option =
    match strings with
    | [] -> None
    | first :: rest ->
        let best, _ =
            rest
            |> List.fold
                (fun (best, bestLength) s ->
                    let length = codePointCount s
                    if length > bestLength then (s, length) else (best, bestLength))
                (first, codePointCount first)

        Some best
