package Solution;

use strict;
use warnings;

# even_odd_palindrome($n)
#
# Given a positive integer $n, return a reference to a two-element array
# that holds the number of even and the number of odd integer palindromes
# in the range 1 .. $n, inclusive.
#
# Example 1:
#
#     even_odd_palindrome(3)     # returns [1, 2]
#
#     The integer palindromes are 1, 2, 3. One of them is even, and two of
#     them are odd.
#
# Example 2:
#
#     even_odd_palindrome(12)    # returns [4, 6]
#
#     The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of
#     them are even, and six of them are odd.
#
# Notes:
#     1. 1 <= $n <= 10**3
#     2. The returned array holds the number of even and odd integer
#        palindromes, in that order.
sub even_odd_palindrome {
    my ($n) = @_;
    my ($even, $odd) = (0, 0);
    for my $i (1 .. $n) {
        next if $i ne reverse("$i");
        if ($i % 2 == 0) {
            $even++;
        }
        else {
            $odd++;
        }
    }
    return [$even, $odd];
}

1;
