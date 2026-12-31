package Solution;

use strict;
use warnings;

# truncate_number($number)
#
# A positive floating point number can be decomposed into an integer part
# (the largest integer not greater than the number) and decimals (the
# leftover part, always smaller than 1).
#
# Returns the decimal part of $number.
#
# Example:
#
#   truncate_number(3.5);    # 0.5
#
sub truncate_number {
    my ($number) = @_;
    return $number - int($number);
}

1;
