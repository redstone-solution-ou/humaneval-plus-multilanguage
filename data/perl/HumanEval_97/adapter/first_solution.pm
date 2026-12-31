package Solution;

use strict;
use warnings;

# multiply($x, $y)
#
# Takes two integers and returns the product of their unit digits.
# The unit digit of a negative number is its last decimal digit,
# without the sign. Assume the input is always valid.
#
# Examples:
#
#   multiply(148, 412);    # returns 16
#   multiply(19, 28);      # returns 72
#   multiply(2020, 1851);  # returns 0
#   multiply(14, -15);     # returns 20
sub multiply {
    my ($x, $y) = @_;
    return (abs($x) % 10) * (abs($y) % 10);
}

1;
