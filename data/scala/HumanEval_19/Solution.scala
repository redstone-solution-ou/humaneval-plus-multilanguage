object Solution {

  private val valueOf: Map[String, Int] =
    Vector("zero", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine").zipWithIndex.toMap

  /** Sorts a space-delimited string of number words from smallest to largest.
    *
    * Valid words are "zero", "one", "two", "three", "four", "five", "six",
    * "seven", "eight" and "nine".
    *
    * {{{
    * sortNumbers("three one five") == "one three five"
    * }}}
    *
    * @param numbers the number words, separated by spaces
    * @return the same words, sorted by numeric value and separated by single spaces
    */
  def sortNumbers(numbers: String): String =
    numbers.split(' ').filter(_.nonEmpty).sortBy(valueOf).mkString(" ")
}
