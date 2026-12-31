module Solution

open System

/// Returns the number of beats of a single note.
let private beats (note: string) : int64 =
    match note with
    | "o" -> 4L
    | "o|" -> 2L
    | ".|" -> 1L
    | _ -> invalidArg (nameof note) $"Unknown note: {note}"

/// <summary>
/// Parses a string of musical notes in a special ASCII format, and returns
/// the list of the number of beats that each note lasts, in order.
/// The notes are separated by spaces.
///
/// Here is the legend:
/// "o"  - whole note, lasts four beats
/// "o|" - half note, lasts two beats
/// ".|" - quarter note, lasts one beat
/// </summary>
/// <example>
/// <code>
/// parseMusic "o o| .| o| o| .| .| .| .| o o"
/// // [4L; 2L; 1L; 2L; 2L; 1L; 1L; 1L; 1L; 4L; 4L]
/// </code>
/// </example>
let parseMusic (musicString: string) : int64 list =
    musicString.Split([| ' ' |], StringSplitOptions.RemoveEmptyEntries)
    |> Array.map beats
    |> List.ofArray
