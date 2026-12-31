package Solution;

use strict;
use warnings;

# exchange($lst1, $lst2)
#
# Takes two array references of integers, and determines whether it is
# possible to perform an exchange of elements between them to make @$lst1
# a list of only even numbers.
# There is no limit on the number of exchanged elements between $lst1 and
# $lst2.
#
# If it is possible to exchange elements between $lst1 and $lst2 to make all
# the elements of $lst1 even, returns the string "YES".
# Otherwise, returns the string "NO".
#
# For example:
#
#     exchange([1, 2, 3, 4], [1, 2, 3, 4]);    # "YES"
#     exchange([1, 2, 3, 4], [1, 5, 3, 4]);    # "NO"
#
# It is assumed that the input lists are non-empty.
sub exchange {
    my ($lst1, $lst2) = @_;
    my $evens = grep { $_ % 2 == 0 } @$lst1, @$lst2;
    return $evens >= @$lst1 ? "YES" : "NO";
}

1;
