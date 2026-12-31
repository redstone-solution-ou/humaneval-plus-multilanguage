package Solution;

use strict;
use warnings;

# Returns true if the integer $n is a prime number.
sub _is_prime {
    my ($n) = @_;
    return !!0 if $n < 2;
    return $n == 2 if $n % 2 == 0;
    for (my $d = 3; $d * $d <= $n; $d += 2) {
        return !!0 if $n % $d == 0;
    }
    return !!1;
}

# x_or_y($n, $x, $y)
#
# Returns the value of $x if the integer $n is a prime number, and the
# value of $y otherwise.
#
# Examples:
#   x_or_y(7, 34, 12)   # returns 34
#   x_or_y(15, 8, 5)    # returns 5
sub x_or_y {
    my ($n, $x, $y) = @_;
    return _is_prime($n) ? $x : $y;
}

1;
