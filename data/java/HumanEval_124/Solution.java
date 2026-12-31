public class Solution {

    /**
     * Validates a given date string.
     *
     * <p>The date is valid if all of the following rules are satisfied:
     * <ol>
     *   <li>The date string is not empty.</li>
     *   <li>The number of days is not less than 1 or higher than 31 for months
     *       1, 3, 5, 7, 8, 10, 12. The number of days is not less than 1 or higher
     *       than 30 for months 4, 6, 9, 11. The number of days is not less than 1
     *       or higher than 29 for month 2.</li>
     *   <li>The month is not less than 1 or higher than 12.</li>
     *   <li>The date is in the format {@code mm-dd-yyyy}.</li>
     * </ol>
     *
     * <p>Examples:
     * <pre>{@code
     * validDate("03-11-2000") => true
     * validDate("15-01-2012") => false
     * validDate("04-0-2040") => false
     * validDate("06-04-2020") => true
     * validDate("06/04/2020") => false
     * }</pre>
     *
     * @param date the date string to validate
     * @return {@code true} if the date is valid, {@code false} otherwise
     */
    public static boolean validDate(String date) {
        if (!date.matches("[0-9]{2}-[0-9]{2}-[0-9]{4}")) {
            return false;
        }
        int month = Integer.parseInt(date.substring(0, 2));
        int day = Integer.parseInt(date.substring(3, 5));
        int maxDay = switch (month) {
            case 1, 3, 5, 7, 8, 10, 12 -> 31;
            case 4, 6, 9, 11 -> 30;
            case 2 -> 29;
            default -> 0;
        };
        return day >= 1 && day <= maxDay;
    }
}
