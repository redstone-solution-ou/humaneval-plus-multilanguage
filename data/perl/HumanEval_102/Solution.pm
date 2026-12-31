package Solution;

use strict;
use warnings;

# choose_num($x, $y)
#
# Takes two positive integers $x and $y and returns the biggest even
# integer that is in the range [$x, $y] inclusive. If there is no such
# number, returns -1.
#
# For example:
#   choose_num(12, 15)    # returns 14
#   choose_num(13, 12)    # returns -1
sub choose_num {
    my ($x, $y) = @_;
    my $largest = $y % 2 == 0 ? $y : $y - 1;
    return $largest >= $x ? $largest : -1;
}

1;
