package Solution;

use strict;
use warnings;

use Math::BigInt;

# is_simple_power($x, $n)
#
# Returns true if the number $x is a simple power of $n, and false in other
# cases. $x is a simple power of $n if $n ** $k == $x for some integer $k >= 0.
#
# $x and $n are integers of any size, given as Math::BigInt objects. They can
# be zero or negative. The sub returns a boolean and does not modify its
# arguments.
#
# For example (with the integers written as plain numbers):
#
#   is_simple_power(1, 4)   # true
#   is_simple_power(2, 2)   # true
#   is_simple_power(8, 2)   # true
#   is_simple_power(3, 2)   # false
#   is_simple_power(3, 1)   # false
#   is_simple_power(5, 3)   # false
sub is_simple_power {
    my ($x, $n) = @_;

    # $n ** 0 is 1 for each $n.
    return !!1 if $x == 1;

    # The powers of 0, 1 and -1 do not grow, so the loop below cannot handle them.
    return $x == 0 ? !!1 : !!0 if $n == 0;
    return !!0 if $n == 1;
    return $x == -1 ? !!1 : !!0 if $n == -1;

    my $limit = Math::BigInt->new("$x")->babs;
    my $base  = Math::BigInt->new("$n");
    my $power = $base->copy;
    while ($power->copy->babs <= $limit) {
        return !!1 if $power == $x;
        $power = $power * $base;
    }
    return !!0;
}

1;
