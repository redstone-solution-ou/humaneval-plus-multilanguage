package Solution;

use strict;
use warnings;

# fizz_buzz($n)
#
# Returns the number of times the digit 7 appears in the non-negative
# integers less than $n which are divisible by 11 or 13.
#
#   fizz_buzz(50)    # returns 0
#   fizz_buzz(78)    # returns 2
#   fizz_buzz(79)    # returns 3
sub fizz_buzz {
    my ($n) = @_;
    my $count = 0;
    for my $i (0 .. $n - 1) {
        next if $i % 11 && $i % 13;
        $count += ($i =~ tr/7//);
    }
    return $count;
}

1;
