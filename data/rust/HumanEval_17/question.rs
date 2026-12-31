/// Parses a string of musical notes in a special ASCII format and returns
/// the number of beats that each note lasts, in order.
///
/// The notes are separated by spaces. Here is the legend:
///
/// - `"o"` - whole note, lasts four beats
/// - `"o|"` - half note, lasts two beats
/// - `".|"` - quarter note, lasts one beat
///
/// # Examples
///
/// ```
/// assert_eq!(
///     parse_music("o o| .| o| o| .| .| .| .| o o"),
///     vec![4, 2, 1, 2, 2, 1, 1, 1, 1, 4, 4]
/// );
/// ```
pub fn parse_music(music_string: &str) -> Vec<i64> {
    todo!()
}
