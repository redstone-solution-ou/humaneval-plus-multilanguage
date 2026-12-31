package Solution;

use strict;
use warnings;

use List::Util qw(sum0);

# mean_absolute_deviation($numbers)
#
# For a given reference to a non-empty array of numbers, calculate the
# Mean Absolute Deviation around the mean of this dataset.
#
# Mean Absolute Deviation is the average absolute difference between each
# element and a centerpoint (the mean in this case):
#
#     MAD = average | x - x_mean |
#
# Returns the Mean Absolute Deviation as a number.
#
# Example:
#
#     mean_absolute_deviation([1.0, 2.0, 3.0, 4.0]);    # returns 1.0
#
sub mean_absolute_deviation {
    my ($numbers) = @_;
    my $count = scalar @$numbers;
    my $mean  = sum0(@$numbers) / $count;
    return sum0(map { abs($_ - $mean) } @$numbers) / $count;
}

1;
