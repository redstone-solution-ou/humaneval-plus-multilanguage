#include <cstddef>
#include <stdexcept>
#include <string>

/// Validates a date string.
///
/// Returns true if the date is valid, and false otherwise.
/// The date is valid if all of the following rules are satisfied:
/// 1. The date string is not empty.
/// 2. The number of days is not less than 1 or higher than 31 for months
///    1, 3, 5, 7, 8, 10, 12. The number of days is not less than 1 or higher
///    than 30 for months 4, 6, 9, 11. The number of days is not less than 1 or
///    higher than 29 for month 2.
/// 3. The month is not less than 1 or higher than 12.
/// 4. The date is in the format mm-dd-yyyy (exactly two digits, two digits and
///    four digits, separated by '-').
///
/// Examples:
///   valid_date("03-11-2000") => true
///   valid_date("15-01-2012") => false
///   valid_date("04-0-2040") => false
///   valid_date("06-04-2020") => true
///   valid_date("06/04/2020") => false
bool valid_date(const std::string& date) {
    if (date.size() != 10) {
        return false;
    }
    for (std::size_t i = 0; i < date.size(); ++i) {
        if (i == 2 || i == 5) {
            if (date[i] != '-') {
                return false;
            }
        } else if (date[i] < '0' || date[i] > '9') {
            return false;
        }
    }

    const int month = (date[0] - '0') * 10 + (date[1] - '0');
    const int day = (date[3] - '0') * 10 + (date[4] - '0');
    if (month < 1 || month > 12) {
        return false;
    }

    int max_day = 31;
    if (month == 2) {
        max_day = 29;
    } else if (month == 4 || month == 6 || month == 9 || month == 11) {
        max_day = 30;
    }
    return day >= 1 && day <= max_day;
}
