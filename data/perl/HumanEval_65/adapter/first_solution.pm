package Solution;

use strict;
use warnings;

# circular_shift($x, $shift)
#
# Circular shift the digits of the non-negative integer $x: shift the digits
# right by $shift places, and return the result as a string.
# If $shift is greater than the number of digits, return the digits reversed.
#
#   circular_shift(12, 1)    # returns "21"
#   circular_shift(12, 2)    # returns "12"
sub circular_shift {
    my ($x, $shift) = @_;
    my $digits = "$x";
    my $n      = length $digits;
    return scalar reverse $digits if $shift > $n;

    my $split = $n - $shift;
    return substr($digits, $split) . substr($digits, 0, $split);
}

1;
