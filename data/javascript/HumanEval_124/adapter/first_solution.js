const DAYS_IN_MONTH = [31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];

/**
 * Validates a date string.
 *
 * The date is valid if all of the following rules are satisfied:
 * 1. The date string is not empty.
 * 2. The day is between 1 and 31 for months 1, 3, 5, 7, 8, 10 and 12,
 *    between 1 and 30 for months 4, 6, 9 and 11, and between 1 and 29
 *    for month 2.
 * 3. The month is between 1 and 12.
 * 4. The date is in the format mm-dd-yyyy.
 *
 * @example
 * validDate("03-11-2000"); // => true
 * validDate("15-01-2012"); // => false
 * validDate("04-0-2040"); // => false
 * validDate("06-04-2020"); // => true
 * validDate("06/04/2020"); // => false
 *
 * @param {string} date - The date string to validate.
 * @returns {boolean} `true` if the date is valid, otherwise `false`.
 */
export function validDate(date) {
  const match = /^(\d{2})-(\d{2})-\d{4}$/.exec(date);
  if (match === null) {
    return false;
  }
  const month = Number(match[1]);
  const day = Number(match[2]);
  if (month < 1 || month > 12) {
    return false;
  }
  return day >= 1 && day <= DAYS_IN_MONTH[month - 1];
}
