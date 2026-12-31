package Solution;

use strict;
use warnings;

# Returns true if the given integer $n is the product of 3 prime numbers,
# and false otherwise.
#
# $n is always less than 100.
#
# Example:
#
#   is_multiply_prime(30)    # true, because 30 = 2 * 3 * 5
sub is_multiply_prime {
    my ($n) = @_;
    return _count_prime_factors($n) == 3;
}

# Returns the number of prime factors of $n, counted with multiplicity
# (0 if $n is less than 2).
sub _count_prime_factors {
    my ($n) = @_;
    return 0 if $n < 2;

    my $count = 0;
    for (my $p = 2; $p * $p <= $n; $p++) {
        while ($n % $p == 0) {
            $n /= $p;
            $count++;
        }
    }
    $count++ if $n > 1;
    return $count;
}

1;
