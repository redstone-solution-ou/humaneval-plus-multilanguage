/**
 * Parses a string representing musical notes in a special ASCII format and returns
 * the list of the number of beats that each note lasts, in order.
 *
 * The notes are separated by spaces. Here is the legend:
 * - `"o"`: whole note, lasts four beats
 * - `"o|"`: half note, lasts two beats
 * - `".|"`: quarter note, lasts one beat
 *
 * An empty string contains no notes, so the result is an empty list.
 *
 * Example:
 * ```
 * parseMusic("o o| .| o| o| .| .| .| .| o o") // [4, 2, 1, 2, 2, 1, 1, 1, 1, 4, 4]
 * ```
 */
fun parseMusic(musicString: String): List<Long> {
    return musicString.split(' ')
        .filter { it.isNotEmpty() }
        .map(::beatsOf)
}

private fun beatsOf(note: String): Long = when (note) {
    "o" -> 4L
    "o|" -> 2L
    ".|" -> 1L
    else -> throw IllegalArgumentException("Unknown note: $note")
}
