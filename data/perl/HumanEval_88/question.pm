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
    die "not implemented\n";
}

1;
