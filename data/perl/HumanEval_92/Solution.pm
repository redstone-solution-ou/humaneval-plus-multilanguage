package Solution;

use strict;
use warnings;

use B ();
use Math::BigInt;

# True if the scalar behind the reference is stored as an integer, and not as
# floating point.
sub _is_integer {
    my ($ref) = @_;
    my $flags = B::svref_2object($ref)->FLAGS;
    return ($flags & B::SVf_IOK()) && !($flags & B::SVf_NOK());
}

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

    # Check the storage before any arithmetic, which can change the flags.
    for my $ref (\$x, \$y, \$z) {
        return !!0 unless _is_integer($ref);
    }

    # Big integers keep the sums exact beyond 64 bits.
    my ($p, $q, $r) = map { Math::BigInt->new("$_") } $x, $y, $z;
    return !!($p + $q == $r || $p + $r == $q || $q + $r == $p);
}

1;
