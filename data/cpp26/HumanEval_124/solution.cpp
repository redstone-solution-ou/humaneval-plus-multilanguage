#include <array>
#include <cstddef>
#include <stdexcept>
#include <string_view>

/// Validates a given date string: returns true if the date is valid,
/// and false otherwise.
///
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
///   valid_date("03-11-2000") == true
///   valid_date("15-01-2012") == false
///   valid_date("04-0-2040") == false
///   valid_date("06-04-2020") == true
///   valid_date("06/04/2020") == false
bool valid_date(std::string_view date) {
    constexpr std::string_view format = "mm-dd-yyyy";
    if (date.size() != format.size()) {
        return false;
    }
    for (std::size_t i = 0; i < format.size(); ++i) {
        const bool ok = format[i] == '-' ? date[i] == '-'
                                         : date[i] >= '0' && date[i] <= '9';
        if (!ok) {
            return false;
        }
    }

    const auto two_digits = [date](std::size_t pos) {
        return (date[pos] - '0') * 10 + (date[pos + 1] - '0');
    };
    const int month = two_digits(0);
    const int day = two_digits(3);
    if (month < 1 || month > 12) {
        return false;
    }

    constexpr std::array<int, 12> max_days{31, 29, 31, 30, 31, 30,
                                           31, 31, 30, 31, 30, 31};
    return day >= 1 && day <= max_days[static_cast<std::size_t>(month - 1)];
}
