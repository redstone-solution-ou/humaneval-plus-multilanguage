package Solution;

use strict;
use warnings;

use Math::BigInt;

# digits($n)
#
# Given a positive integer $n (a Math::BigInt object), return the product of
# its odd digits, as a Math::BigInt object.
# Return 0 if all digits are even.
#
# For example:
#   digits(Math::BigInt->new("1"))    # 1
#   digits(Math::BigInt->new("4"))    # 0
#   digits(Math::BigInt->new("235"))  # 15
sub digits {
    my ($n) = @_;
    die "not implemented\n";
}

1;
