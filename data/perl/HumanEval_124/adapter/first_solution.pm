package Solution;

use strict;
use warnings;

# valid_date($date)
#
# Validates a given date string. Returns a true value if the date is valid,
# and a false value otherwise.
#
# The date is valid if all of the following rules are satisfied:
#   1. The date string is not empty.
#   2. The number of days is not less than 1 or higher than 31 for months
#      1, 3, 5, 7, 8, 10, 12. The number of days is not less than 1 or higher
#      than 30 for months 4, 6, 9, 11. The number of days is not less than 1
#      or higher than 29 for month 2.
#   3. The month is not less than 1 or higher than 12.
#   4. The date is in the format: mm-dd-yyyy
#
# Examples:
#   valid_date('03-11-2000')    # true
#   valid_date('15-01-2012')    # false
#   valid_date('04-0-2040')     # false
#   valid_date('06-04-2020')    # true
#   valid_date('06/04/2020')    # false
sub valid_date {
    my ($date) = @_;
    my ($month, $day) = $date =~ /\A([0-9]{2})-([0-9]{2})-[0-9]{4}\z/
        or return !!0;
    return !!0 if $month < 1 || $month > 12;

    my @max_days = (31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);
    return $day >= 1 && $day <= $max_days[$month - 1];
}

1;
