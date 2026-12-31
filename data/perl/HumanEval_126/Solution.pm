package Solution;

use strict;
use warnings;

# is_sorted($lst)
#
# Given a reference to an array of numbers, return whether or not they are
# sorted in ascending order. If the array has more than 1 duplicate of the
# same number, return false. Assume no negative numbers and only integers.
#
# Returns a boolean: a true value (!!1) or a false value (!!0).
#
# Examples:
#   is_sorted([5])                      # true
#   is_sorted([1, 2, 3, 4, 5])          # true
#   is_sorted([1, 3, 2, 4, 5])          # false
#   is_sorted([1, 2, 3, 4, 5, 6])       # true
#   is_sorted([1, 2, 3, 4, 5, 6, 7])    # true
#   is_sorted([1, 3, 2, 4, 5, 6, 7])    # false
#   is_sorted([1, 2, 2, 3, 3, 4])       # true
#   is_sorted([1, 2, 2, 2, 3, 4])       # false
sub is_sorted {
    my ($lst) = @_;
    for my $i (1 .. $#$lst) {
        return !!0 if $lst->[$i] < $lst->[$i - 1];

        # The items up to $i are in order, so equal items are adjacent.
        return !!0 if $i >= 2 && $lst->[$i] == $lst->[$i - 2];
    }
    return !!1;
}

1;
