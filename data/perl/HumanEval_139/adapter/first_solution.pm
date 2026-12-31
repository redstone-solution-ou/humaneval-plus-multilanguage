package Solution;

use strict;
use warnings;
use Math::BigInt;

# special_factorial($n)
#
# The Brazilian factorial is defined as:
#
#     brazilian_factorial($n) = $n! * ($n-1)! * ($n-2)! * ... * 1!
#
# where $n > 0.
#
# Takes an integer $n and returns the special factorial of this integer,
# as a Math::BigInt object (the result can be far larger than a native integer).
#
# For example:
#
#     special_factorial(4)    # Math::BigInt->new("288")
#
sub special_factorial {
    my ($n) = @_;
    my $factorial = Math::BigInt->new(1);
    my $result    = Math::BigInt->new(1);
    for my $i (1 .. $n) {
        $factorial->bmul($i);
        $result->bmul($factorial);
    }
    return $result;
}

1;
