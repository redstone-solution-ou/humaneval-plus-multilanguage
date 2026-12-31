package Solution;

use strict;
use warnings;

# rounded_avg($n, $m)
#
# Given two positive integers $n and $m, compute the average of the integers
# from $n through $m (including $n and $m). Round the average to the nearest
# integer (a tie, such as 26.5, goes to the nearest even integer) and return
# it as a binary string with the prefix "0b".
# If $n is greater than $m, return -1.
#
# Examples:
#   rounded_avg(1, 5)    # => "0b11"
#   rounded_avg(7, 5)    # => -1
#   rounded_avg(10, 20)  # => "0b1111"
#   rounded_avg(20, 33)  # => "0b11010"
sub rounded_avg {
    my ($n, $m) = @_;
    return -1 if $n > $m;

    # The average of consecutive integers is the midpoint of the two ends.
    my $sum = $n + $m;
    my $avg = $sum >> 1;

    # An odd sum is a tie: round to the even neighbour.
    $avg++ if $sum % 2 && $avg % 2;

    return sprintf("0b%b", $avg);
}

1;
