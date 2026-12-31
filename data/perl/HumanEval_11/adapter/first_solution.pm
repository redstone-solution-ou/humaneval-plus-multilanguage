package Solution;

use strict;
use warnings;

# string_xor($x, $y)
#
# Takes two strings $x and $y consisting only of 1s and 0s.
# Performs a binary XOR on these inputs and returns the result, also as a string.
#
#   string_xor('010', '110')    # returns '100'
sub string_xor {
    my ($x, $y) = @_;
    my $len = length($x) < length($y) ? length($x) : length($y);
    my $result = '';
    for my $i (0 .. $len - 1) {
        $result .= substr($x, $i, 1) eq substr($y, $i, 1) ? '0' : '1';
    }
    return $result;
}

1;
