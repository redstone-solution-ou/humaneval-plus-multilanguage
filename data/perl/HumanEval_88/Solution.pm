package Solution;

use strict;
use warnings;

# sort_array($array)
#
# Given a reference to an array of non-negative integers (each one fits in a
# signed 64-bit integer), return a reference to a sorted copy of the array.
# Sort in ascending order if the sum of the first element and the last element
# is odd, or in descending order if that sum is even.
#
# Note:
#   * don't change the given array.
#
# Examples:
#   sort_array([])                     # => []
#   sort_array([5])                    # => [5]
#   sort_array([2, 4, 3, 0, 1, 5])     # => [0, 1, 2, 3, 4, 5]
#   sort_array([2, 4, 3, 0, 1, 5, 6])  # => [6, 5, 4, 3, 2, 1, 0]
sub sort_array {
    my ($array) = @_;
    return [] unless @$array;

    # The sum is odd exactly when the parities differ; this avoids overflow.
    my $sum_is_odd = ($array->[0] % 2) != ($array->[-1] % 2);

    my @sorted = $sum_is_odd
        ? sort { $a <=> $b } @$array
        : sort { $b <=> $a } @$array;
    return \@sorted;
}

1;
