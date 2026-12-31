package Solution;

use strict;
use warnings;

# sort_array($arr)
#
# Takes a reference to an array of integers and returns a reference to a new
# array with the same integers, sorted in ascending order by the number of
# ones in their binary representation. Integers with the same number of ones
# are sorted by their decimal value, in ascending order.
#
# For a negative integer, count the ones in the binary representation of its
# absolute value (for example, -5 has two ones, as 5 is 101 in binary).
#
# The input array is not modified.
#
# Examples:
#
#   sort_array([1, 5, 2, 3, 4])         # returns [1, 2, 4, 3, 5]
#   sort_array([-2, -3, -4, -5, -6])    # returns [-4, -2, -6, -5, -3]
#   sort_array([1, 0, 2, 3, 4])         # returns [0, 1, 2, 4, 3]
sub sort_array {
    my ($arr) = @_;
    die "not implemented\n";
}

1;
