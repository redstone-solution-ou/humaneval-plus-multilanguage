package Solution;

use strict;
use warnings;

# compare_one($x, $y)
#
# Takes two values, each of which is an integer, a floating-point number, or a
# string representing a real number, and returns the larger one exactly as it
# was given: a number is returned as a number, and a string is returned as the
# same, unmodified string.
# Returns undef if the values are equal.
#
# Note: if a real number is represented as a string, the decimal separator
# might be "." or ",".
#
#   compare_one(1, 2.5)      # returns 2.5
#   compare_one(1, "2,3")    # returns "2,3"
#   compare_one("5,1", "6")  # returns "6"
#   compare_one("1", 1)      # returns undef
sub compare_one {
    my ($x, $y) = @_;
    die "not implemented\n";
}

1;
