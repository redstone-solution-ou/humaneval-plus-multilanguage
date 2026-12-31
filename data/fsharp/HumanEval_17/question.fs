module Solution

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
    failwith "not implemented"
