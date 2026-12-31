package Solution;

use strict;
use warnings;

# count_up_to($n)
#
# Takes a non-negative integer $n and returns a reference to an array of all
# the prime numbers that are less than $n, in ascending order.
#
# For example:
#   count_up_to(5)   # => [2, 3]
#   count_up_to(11)  # => [2, 3, 5, 7]
#   count_up_to(0)   # => []
#   count_up_to(20)  # => [2, 3, 5, 7, 11, 13, 17, 19]
#   count_up_to(1)   # => []
#   count_up_to(18)  # => [2, 3, 5, 7, 11, 13, 17]
sub count_up_to {
    my ($n) = @_;
    my @primes;
    my @composite;
    for my $i (2 .. $n - 1) {
        next if $composite[$i];
        push @primes, $i;
        for (my $j = $i * $i; $j < $n; $j += $i) {
            $composite[$j] = 1;
        }
    }
    return \@primes;
}

1;
