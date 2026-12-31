private val DATE_FORMAT = Regex("([0-9]{2})-([0-9]{2})-([0-9]{4})")

/**
 * Validates the given date string and returns `true` if the date is valid, otherwise `false`.
 *
 * The date is valid if all of the following rules are satisfied:
 * 1. The date string is not empty.
 * 2. The number of days is not less than 1 or higher than 31 for months 1, 3, 5, 7, 8, 10, 12.
 *    The number of days is not less than 1 or higher than 30 for months 4, 6, 9, 11.
 *    The number of days is not less than 1 or higher than 29 for month 2.
 * 3. The month is not less than 1 or higher than 12.
 * 4. The date is in the format: mm-dd-yyyy
 *
 * Examples:
 * ```
 * validDate("03-11-2000") // true
 * validDate("15-01-2012") // false
 * validDate("04-0-2040")  // false
 * validDate("06-04-2020") // true
 * validDate("06/04/2020") // false
 * ```
 */
fun validDate(date: String): Boolean {
    val match = DATE_FORMAT.matchEntire(date) ?: return false
    val month = match.groupValues[1].toInt()
    val day = match.groupValues[2].toInt()
    val maxDay = when (month) {
        1, 3, 5, 7, 8, 10, 12 -> 31
        4, 6, 9, 11 -> 30
        2 -> 29
        else -> return false
    }
    return day in 1..maxDay
}
