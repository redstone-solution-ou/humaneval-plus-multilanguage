package Solution;

use strict;
use warnings;

# will_it_fly($q, $w)
#
# Returns true if the object $q will fly, and false otherwise.
#
# $q is a reference to an array of numbers, and $w is a number.
# The object $q will fly if it is balanced (the array is a palindrome) and
# the sum of its elements is less than or equal to the maximum possible
# weight $w.
#
# Examples:
#
#   will_it_fly([1, 2], 5)       # false
#   # 1+2 is less than the maximum possible weight, but it's unbalanced.
#
#   will_it_fly([3, 2, 3], 1)    # false
#   # it's balanced, but 3+2+3 is more than the maximum possible weight.
#
#   will_it_fly([3, 2, 3], 9)    # true
#   # 3+2+3 is less than the maximum possible weight, and it's balanced.
#
#   will_it_fly([3], 5)          # true
#   # 3 is less than the maximum possible weight, and it's balanced.
sub will_it_fly {
    my ($q, $w) = @_;

    my $sum = 0;
    $sum += $_ for @$q;
    return !!0 if $sum > $w;

    my ($i, $j) = (0, $#$q);
    while ($i < $j) {
        return !!0 if $q->[$i] != $q->[$j];
        $i++;
        $j--;
    }

    return !!1;
}

1;
