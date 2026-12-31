/// Parses a string of musical notes written in a special ASCII format.
///
/// The notes in the string are separated by spaces. Here is the legend:
/// - `"o"`: whole note, lasts four beats
/// - `"o|"`: half note, lasts two beats
/// - `".|"`: quarter note, lasts one beat
///
/// Example:
/// ```swift
/// parseMusic("o o| .| o| o| .| .| .| .| o o")
/// // [4, 2, 1, 2, 2, 1, 1, 1, 1, 4, 4]
/// ```
///
/// - Parameter musicString: The notes to parse.
/// - Returns: The number of beats that each note lasts, in the order of the notes.
func parseMusic(_ musicString: String) -> [Int] {
    fatalError("not implemented")
}
