package Solution;

use strict;
use warnings;

use List::Util qw(sum0);

# Returns true if $n is a prime number.
sub _is_prime {
    my ($n) = @_;
    return 0 if $n < 2;
    return 1 if $n < 4;
    return 0 if $n % 2 == 0 || $n % 3 == 0;
    for (my $i = 5; $i * $i <= $n; $i += 6) {
        return 0 if $n % $i == 0 || $n % ($i + 2) == 0;
    }
    return 1;
}

# skjkasdkd($lst)
#
# You are given a reference to an array of integers.
# Find the largest prime value in it and return the sum of its digits.
# The array always contains at least one prime.
#
# Examples:
#   skjkasdkd([0, 3, 2, 1, 3, 5, 7, 4, 5, 5, 5, 2, 181, 32, 4, 32, 3, 2, 32, 324, 4, 3])   # returns 10
#   skjkasdkd([1, 0, 1, 8, 2, 4597, 2, 1, 3, 40, 1, 2, 1, 2, 4, 2, 5, 1])                  # returns 25
#   skjkasdkd([1, 3, 1, 32, 5107, 34, 83278, 109, 163, 23, 2323, 32, 30, 1, 9, 3])         # returns 13
#   skjkasdkd([0, 724, 32, 71, 99, 32, 6, 0, 5, 91, 83, 0, 5, 6])                          # returns 11
#   skjkasdkd([0, 81, 12, 3, 1, 21])                                                       # returns 3
#   skjkasdkd([0, 8, 1, 2, 1, 7])                                                          # returns 7
sub skjkasdkd {
    my ($lst) = @_;
    # Try the values from the largest to the smallest: the first prime wins.
    for my $n (sort { $b <=> $a } @$lst) {
        return sum0(split //, $n) if _is_prime($n);
    }
    return 0;
}

1;
