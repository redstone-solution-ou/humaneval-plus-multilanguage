package Solution;

use strict;
use warnings;

# largest_prime_factor($n)
#
# Returns the largest prime factor of the integer $n.
# Assume that $n > 1 and that $n is not a prime.
#
#   largest_prime_factor(13195)   # returns 29
#   largest_prime_factor(2048)    # returns 2
sub largest_prime_factor {
    my ($n) = @_;
    my $largest = 1;
    my $factor  = 2;
    while ($factor * $factor <= $n) {
        if ($n % $factor == 0) {
            $largest = $factor;
            $n = int($n / $factor);
        }
        else {
            $factor++;
        }
    }
    # What remains is a prime that is at least as large as the factors found.
    $largest = $n if $n > 1;
    return $largest;
}

1;
