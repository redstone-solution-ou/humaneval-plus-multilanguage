package Solution;

use strict;
use warnings;

use POSIX ();

# sum_squares($numbers)
#
# Takes a reference to an array of numbers. Rounds each element up to the
# nearest integer (its ceiling), then returns the sum of the squares of the
# rounded numbers, as an integer.
#
# Examples:
#
#   sum_squares([1, 2, 3])       # returns 14
#   sum_squares([1, 4, 9])       # returns 98
#   sum_squares([1, 3, 5, 7])    # returns 84
#   sum_squares([1.4, 4.2, 0])   # returns 29
#   sum_squares([-2.4, 1, 1])    # returns 6
sub sum_squares {
    my ($numbers) = @_;
    my $sum = 0;
    for my $number (@$numbers) {
        my $rounded = POSIX::ceil($number);
        $sum += $rounded * $rounded;
    }
    return $sum;
}

1;
