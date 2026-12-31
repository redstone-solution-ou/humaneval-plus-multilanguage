module Solution

/// Returns the encoded string, made by cycling groups of three characters.
let encodeCyclic (s: string) : string =
    s.ToCharArray()
    // Split the string into groups of length 3 (the last one may be shorter).
    |> Array.chunkBySize 3
    // Cycle the elements in each group, unless the group has fewer than 3 elements.
    |> Array.collect (function
        | [| a; b; c |] -> [| b; c; a |]
        | group -> group)
    |> System.String

/// Takes as input a string encoded with the encodeCyclic function.
/// Returns the decoded string.
let decodeCyclic (s: string) : string =
    s.ToCharArray()
    |> Array.chunkBySize 3
    |> Array.collect (function
        | [| a; b; c |] -> [| c; a; b |]
        | group -> group)
    |> System.String
