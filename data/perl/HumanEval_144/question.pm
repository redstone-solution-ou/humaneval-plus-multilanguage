package Solution;

use strict;
use warnings;

# simplify($x, $n)
#
# Simplifies the expression $x * $n. Returns true if $x * $n evaluates to a
# whole number, and false otherwise. Both $x and $n are strings that represent
# a fraction in the format "<numerator>/<denominator>", where both the
# numerator and the denominator are positive whole numbers.
#
# You can assume that $x and $n are valid fractions, and that they do not have
# zero as denominator.
#
#   simplify("1/5", "5/1")     # true
#   simplify("1/6", "2/1")     # false
#   simplify("7/10", "10/2")   # false
sub simplify {
    my ($x, $n) = @_;
    die "not implemented\n";
}

1;
