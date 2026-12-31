object Solution {

  /** Returns `s` encoded by cycling groups of three characters.
    *
    * The string is split into consecutive groups of three characters, and the
    * first character of each group moves to its end. A last group of fewer than
    * three characters is left unchanged.
    */
  def encodeCyclic(s: String): String =
    s.grouped(3)
      .map(group => if (group.length == 3) group.tail + group.head else group)
      .mkString

  /** Takes as input a string encoded with [[encodeCyclic]] and returns the
    * decoded string.
    *
    * @param s a string encoded with `encodeCyclic`
    * @return the original string
    */
  def decodeCyclic(s: String): String =
    s.grouped(3)
      .map(group => if (group.length == 3) s"${group.last}${group.init}" else group)
      .mkString
}
