public static class Solution
{
    /// <summary>
    /// Validates a given date string and returns <c>true</c> if the date is valid,
    /// otherwise <c>false</c>.
    /// </summary>
    /// <remarks>
    /// The date is valid if all of the following rules are satisfied:
    /// <list type="number">
    /// <item><description>The date string is not empty.</description></item>
    /// <item><description>
    /// The number of days is not less than 1 or higher than 31 for months 1, 3, 5, 7, 8, 10, 12.
    /// The number of days is not less than 1 or higher than 30 for months 4, 6, 9, 11.
    /// The number of days is not less than 1 or higher than 29 for month 2.
    /// </description></item>
    /// <item><description>The month is not less than 1 or higher than 12.</description></item>
    /// <item><description>The date is in the format mm-dd-yyyy.</description></item>
    /// </list>
    /// </remarks>
    /// <example>
    /// <code>
    /// Solution.ValidDate("03-11-2000") // => true
    /// Solution.ValidDate("15-01-2012") // => false
    /// Solution.ValidDate("04-0-2040")  // => false
    /// Solution.ValidDate("06-04-2020") // => true
    /// Solution.ValidDate("06/04/2020") // => false
    /// </code>
    /// </example>
    /// <param name="date">The date string to validate.</param>
    /// <returns><c>true</c> if the date is valid; otherwise, <c>false</c>.</returns>
    public static bool ValidDate(string date)
    {
        if (date.Length != 10)
        {
            return false;
        }

        for (int i = 0; i < date.Length; i++)
        {
            bool matches = i is 2 or 5 ? date[i] == '-' : char.IsAsciiDigit(date[i]);
            if (!matches)
            {
                return false;
            }
        }

        int month = TwoDigits(date, 0);
        int day = TwoDigits(date, 3);

        int maxDay = month switch
        {
            1 or 3 or 5 or 7 or 8 or 10 or 12 => 31,
            4 or 6 or 9 or 11 => 30,
            2 => 29,
            _ => 0,
        };

        return day >= 1 && day <= maxDay;
    }

    private static int TwoDigits(string text, int start) =>
        (text[start] - '0') * 10 + (text[start + 1] - '0');
}
