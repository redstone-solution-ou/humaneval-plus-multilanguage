package Solution;

use strict;
use warnings;

# Greatest common divisor of two non-negative integers.
sub _gcd {
    my ($p, $q) = @_;
    ($p, $q) = ($q, $p % $q) while $q;
    return $p;
}

# Parses "<numerator>/<denominator>" and returns the pair in lowest terms.
sub _reduced {
    my ($fraction) = @_;
    use integer;
    my ($num, $den) = map { $_ + 0 } split m{/}, $fraction;
    my $g = _gcd($num, $den);
    return ($num / $g, $den / $g);
}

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
    my ($x_num, $x_den) = _reduced($x);
    my ($n_num, $n_den) = _reduced($n);

    # With both fractions in lowest terms, each denominator must divide the
    # numerator of the other fraction. This avoids products that overflow.
    return $n_num % $x_den == 0 && $x_num % $n_den == 0;
}

1;
