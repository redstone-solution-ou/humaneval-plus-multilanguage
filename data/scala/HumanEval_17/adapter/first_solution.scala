object Solution {

  /** Parses a string of musical notes written in a special ASCII format and
    * returns the list of the number of beats that each note lasts, in order.
    *
    * The notes are separated by spaces. Here is the legend:
    *  - `"o"`: whole note, lasts four beats
    *  - `"o|"`: half note, lasts two beats
    *  - `".|"`: quarter note, lasts one beat
    *
    * {{{
    * parseMusic("o o| .| o| o| .| .| .| .| o o")
    * // List(4, 2, 1, 2, 2, 1, 1, 1, 1, 4, 4)
    * }}}
    *
    * @param musicString the notes, separated by spaces
    * @return the duration of each note, in beats
    */
  def parseMusic(musicString: String): List[Long] =
    musicString.split(' ').toList.filter(_.nonEmpty).map(beats)

  private def beats(note: String): Long = note match {
    case "o"  => 4L
    case "o|" => 2L
    case ".|" => 1L
    case _    => throw new IllegalArgumentException(s"unknown note: $note")
  }
}
