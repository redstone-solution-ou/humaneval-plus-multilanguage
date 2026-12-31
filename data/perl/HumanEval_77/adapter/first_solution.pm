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

    # The sign does not matter: (-x)**3 == -(x**3).
    my $m = Math::BigInt->new("$n")->babs;
    return !!1 if $m->is_zero;

    my $root = _integer_cube_root($m);
    return $root * $root * $root == $m ? !!1 : !!0;
}

# Floor of the cube root of a positive Math::BigInt, by Newton's method.
sub _integer_cube_root {
    my ($m) = @_;

    # Start from a power of ten that is not below the root.
    my $digits = length $m->bstr;
    my $x = Math::BigInt->new(10)->bpow(int(($digits + 2) / 3));

    while (1) {
        my $square = $x * $x;
        my $quotient = $m / $square;
        my $next = ($x * 2 + $quotient) / 3;
        last if $next >= $x;
        $x = $next;
    }
    return $x;
}

1;
