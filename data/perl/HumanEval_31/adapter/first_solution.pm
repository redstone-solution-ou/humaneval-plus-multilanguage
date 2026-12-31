package Solution;

use strict;
use warnings;

# is_prime($n)
#
# Returns true if the integer $n is prime, and false otherwise.
#
#   is_prime(6)        # false
#   is_prime(101)      # true
#   is_prime(11)       # true
#   is_prime(13441)    # true
#   is_prime(61)       # true
#   is_prime(4)        # false
#   is_prime(1)        # false
sub is_prime {
    my ($n) = @_;
    return !!0 if $n < 2;
    return !!1 if $n < 4;
    return !!0 if $n % 2 == 0;
    for (my $i = 3; $i * $i <= $n; $i += 2) {
        return !!0 if $n % $i == 0;
    }
    return !!1;
}

1;
