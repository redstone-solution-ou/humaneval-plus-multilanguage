package Solution;

use strict;
use warnings;

use Math::BigInt;

# closest_integer($value)
#
# Takes a string $value representing a number and returns the closest
# integer to it, as a Math::BigInt object. If the number is equidistant
# from two integers, round it away from zero.
#
# Examples:
#
#   closest_integer("10")      # 10
#   closest_integer("15.3")    # 15
#
# Note:
# Rounding away from zero means that if the given number is equidistant
# from two integers, the one you should return is the one that is the
# farthest from zero. For example, closest_integer("14.5") should
# return 15 and closest_integer("-14.5") should return -15.
sub closest_integer {
    my ($value) = @_;
    die "not implemented\n";
}

1;
