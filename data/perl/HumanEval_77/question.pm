package Solution;

use strict;
use warnings;

use Math::BigInt;

# is_cube($n)
#
# Takes an integer $n (a Math::BigInt object, of any size and sign) and
# returns a true value if this integer is the cube of some integer, and a
# false value otherwise.
#
# Note: you may assume the input is always valid.
#
# Examples:
#   is_cube(Math::BigInt->new(1))     # true
#   is_cube(Math::BigInt->new(2))     # false
#   is_cube(Math::BigInt->new(-1))    # true
#   is_cube(Math::BigInt->new(64))    # true
#   is_cube(Math::BigInt->new(0))     # true
#   is_cube(Math::BigInt->new(180))   # false
sub is_cube {
    my ($n) = @_;
    die "not implemented\n";
}

1;
