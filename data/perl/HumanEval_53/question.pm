package Solution;

use strict;
use warnings;

use Math::BigInt;

# add($x, $y)
#
# Add two numbers $x and $y.
#
# $x and $y are integers of any size, given as Math::BigInt objects.
# Returns the sum as a Math::BigInt object.
#
#   add(Math::BigInt->new("2"), Math::BigInt->new("3"))    # 5
#   add(Math::BigInt->new("5"), Math::BigInt->new("7"))    # 12
sub add {
    my ($x, $y) = @_;
    die "not implemented\n";
}

1;
