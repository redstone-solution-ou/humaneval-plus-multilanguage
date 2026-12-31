package Solution;

use strict;
use warnings;

# hex_key($num)
#
# Receives a hexadecimal number as a string and returns the number of its
# hexadecimal digits that are primes (a prime number, or a prime, is a natural
# number greater than 1 that is not a product of two smaller natural numbers).
#
# Hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F.
# Prime numbers are 2, 3, 5, 7, 11, 13, 17, ...
# So you have to count the following digits: 2, 3, 5, 7,
# B (= decimal 11), D (= decimal 13).
#
# Note: you may assume that the input is always a correct number or an empty
# string, and that the symbols A, B, C, D, E, F are always uppercase.
#
# Examples:
#   hex_key("AB")                  # returns 1
#   hex_key("1077E")               # returns 2
#   hex_key("ABED1A33")            # returns 4
#   hex_key("123456789ABCDEF0")    # returns 6
#   hex_key("2020")                # returns 2
sub hex_key {
    my ($num) = @_;
    my $count = ($num =~ tr/2357BD//);
    return $count;
}

1;
