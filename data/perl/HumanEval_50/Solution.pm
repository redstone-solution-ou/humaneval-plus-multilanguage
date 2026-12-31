package Solution;

use strict;
use warnings;

# encode_shift($s)
#
# Returns the string encoded by shifting every character of $s by 5 in the
# alphabet 'a' .. 'z', wrapping around at the end.
#
#   encode_shift("abc")    # "fgh"
#   encode_shift("xyz")    # "cde"
sub encode_shift {
    my ($s) = @_;
    return join '',
        map { chr((ord($_) + 5 - ord('a')) % 26 + ord('a')) } split //, $s;
}

# decode_shift($s)
#
# Takes a string encoded with encode_shift and returns the decoded string.
#
#   decode_shift("fgh")    # "abc"
#   decode_shift("cde")    # "xyz"
#   decode_shift("")       # ""
#
# $s is a string of characters: each character is one Unicode code point, not
# a byte or a UTF-16 unit. $s can also hold characters outside 'a' .. 'z',
# including non-ASCII ones. Like encode_shift, decode_shift applies the same
# modulo-26 arithmetic to the code point of every character, with a shift of 5
# in the opposite direction, so each character of $s gives exactly one letter
# in 'a' .. 'z'.
#
#   decode_shift("\x{e9}")    # "b"
sub decode_shift {
    my ($s) = @_;
    # With a positive right operand, % never gives a negative result.
    return join '',
        map { chr((ord($_) - 5 - ord('a')) % 26 + ord('a')) } split //, $s;
}

1;
