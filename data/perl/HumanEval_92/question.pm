package Solution;

use strict;
use warnings;

# any_int($x, $y, $z)
#
# Takes 3 numbers. Returns true if one of the numbers is equal to the sum of
# the other two, and all numbers are integers. Returns false in any other case.
#
# A number counts as an integer only when Perl stores it as an integer (an IV,
# such as the literal 3). A number that is stored as floating point (an NV) is
# not an integer, even when its value is whole, such as the literal 3.0.
#
# The integers can be any signed 64-bit integers, and the comparison with the
# sum is exact, even when the sum does not fit in 64 bits.
#
# Examples:
#
#   any_int(5, 2, 7)        # true
#   any_int(3, 2, 2)        # false
#   any_int(3, -2, 1)       # true
#   any_int(3.6, -2.2, 2)   # false
#   any_int(3.0, 4, 7)      # false
#
sub any_int {
    my ($x, $y, $z) = @_;
    die "not implemented\n";
}

1;
