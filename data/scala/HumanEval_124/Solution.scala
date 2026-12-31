object Solution {

  private val DatePattern = """([0-9]{2})-([0-9]{2})-([0-9]{4})""".r

  private def maxDay(month: Int): Int = month match {
    case 2              => 29
    case 4 | 6 | 9 | 11 => 30
    case _              => 31
  }

  /** Validates a date string.
    *
    * The date is valid if all of the following rules are satisfied:
    *
    *   1. The date string is not empty.
    *   1. The number of days is not less than 1 or higher than 31 for months 1, 3, 5, 7, 8, 10, 12.
    *      The number of days is not less than 1 or higher than 30 for months 4, 6, 9, 11.
    *      The number of days is not less than 1 or higher than 29 for month 2.
    *   1. The month is not less than 1 or higher than 12.
    *   1. The date is in the format `mm-dd-yyyy`.
    *
    * Examples:
    * {{{
    * validDate("03-11-2000") // true
    * validDate("15-01-2012") // false
    * validDate("04-0-2040")  // false
    * validDate("06-04-2020") // true
    * validDate("06/04/2020") // false
    * }}}
    *
    * @param date the date string to validate
    * @return `true` if the date is valid, `false` otherwise
    */
  def validDate(date: String): Boolean = date match {
    case DatePattern(mm, dd, _) =>
      val month = mm.toInt
      val day = dd.toInt
      month >= 1 && month <= 12 && day >= 1 && day <= maxDay(month)
    case _ => false
  }
}
