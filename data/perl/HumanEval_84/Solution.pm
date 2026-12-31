package Solution;

use strict;
use warnings;

# solve($n)
#
# Given a non-negative integer $n, return the sum of its decimal digits,
# written in binary.
#
# Examples:
#   solve(1000)    # the sum of digits is 1, returns "1"
#   solve(150)     # the sum of digits is 6, returns "110"
#   solve(147)     # the sum of digits is 12, returns "1100"
#
# Parameters:
#   $n - an integer, 0 <= $n <= 10000
#
# Returns:
#   a string of binary digits, without a prefix or leading zeros
#   ("0" when the sum is 0)
sub solve {
    my ($n) = @_;
    my $sum = 0;
    $sum += $_ for split //, $n;
    return sprintf '%b', $sum;
}

1;
