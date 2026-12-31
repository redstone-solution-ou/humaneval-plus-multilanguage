package Solution;

use strict;
use warnings;

# encrypt($s)
#
# Takes a string $s and returns a string encrypted with the alphabet
# being rotated. The alphabet should be rotated in a manner such that
# the letters shift down by two multiplied to two places.
#
# For example:
#   encrypt('hi')         # returns 'lm'
#   encrypt('asdfghjkl')  # returns 'ewhjklnop'
#   encrypt('gf')         # returns 'kj'
#   encrypt('et')         # returns 'ix'
sub encrypt {
    my ($s) = @_;
    return $s =~ tr/a-z/e-za-d/r;
}

1;
