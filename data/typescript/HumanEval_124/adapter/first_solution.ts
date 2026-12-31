/**
 * Validates a given date string and returns `true` if the date is valid,
 * otherwise `false`.
 *
 * The date is valid if all of the following rules are satisfied:
 * 1. The date string is not empty.
 * 2. The number of days is not less than 1 or higher than 31 for months
 *    1, 3, 5, 7, 8, 10, 12. The number of days is not less than 1 or higher
 *    than 30 for months 4, 6, 9, 11. And the number of days is not less than 1
 *    or higher than 29 for month 2.
 * 3. The month is not less than 1 or higher than 12.
 * 4. The date is in the format: mm-dd-yyyy
 *
 * @example
 * validDate("03-11-2000"); // => true
 * validDate("15-01-2012"); // => false
 * validDate("04-0-2040"); // => false
 * validDate("06-04-2020"); // => true
 * validDate("06/04/2020"); // => false
 */
export function validDate(date: string): boolean {
  if (!/^[0-9]{2}-[0-9]{2}-[0-9]{4}$/.test(date)) {
    return false;
  }
  const month = Number(date.slice(0, 2));
  const day = Number(date.slice(3, 5));
  if (month < 1 || month > 12) {
    return false;
  }
  return day >= 1 && day <= maxDays(month);
}

function maxDays(month: number): number {
  switch (month) {
    case 2:
      return 29;
    case 4:
    case 6:
    case 9:
    case 11:
      return 30;
    default:
      return 31;
  }
}
