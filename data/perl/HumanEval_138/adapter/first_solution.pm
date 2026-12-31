package Solution;

use strict;
use warnings;

# is_equal_to_sum_even($n)
#
# Evaluate whether the given integer $n can be written as the sum of exactly
# 4 positive even numbers. Returns a true value if it can, and a false value
# otherwise.
#
# Examples:
#   is_equal_to_sum_even(4)   # false
#   is_equal_to_sum_even(6)   # false
#   is_equal_to_sum_even(8)   # true
sub is_equal_to_sum_even {
    my ($n) = @_;
    return $n >= 8 && $n % 2 == 0;
}

1;
