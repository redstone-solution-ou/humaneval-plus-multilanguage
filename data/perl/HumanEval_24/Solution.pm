package Solution;

use strict;
use warnings;

# largest_divisor($n)
#
# For a given integer $n (greater than 1), find the largest integer that
# divides $n evenly and is smaller than $n.
#
#   largest_divisor(15)    # 5
#
sub largest_divisor {
    my ($n) = @_;

    # The largest proper divisor is $n divided by its smallest prime factor.
    for (my $d = 2; $d * $d <= $n; $d++) {
        if ($n % $d == 0) {
            use integer;
            return $n / $d;
        }
    }
    return 1;
}

1;
