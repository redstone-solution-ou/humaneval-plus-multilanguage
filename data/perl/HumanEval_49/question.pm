package Solution;

use strict;
use warnings;

# modp($n, $p)
#
# Return 2**$n modulo $p (be aware of numerics: 2**$n itself can be far too
# large for a native integer or a double).
#
# $n is a non-negative integer, and $p is a positive integer below 2**32.
# The result is an integer from 0 to $p - 1.
#
#   modp(3, 5)       # 3
#   modp(1101, 101)  # 2
#   modp(0, 101)     # 1
#   modp(3, 11)      # 8
#   modp(100, 101)   # 1
sub modp {
    my ($n, $p) = @_;
    die "not implemented\n";
}

1;
