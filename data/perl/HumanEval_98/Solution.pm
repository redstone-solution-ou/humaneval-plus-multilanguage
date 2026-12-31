package Solution;

use strict;
use warnings;

# count_upper($s)
#
# Given a string $s, return the number of uppercase vowels (A, E, I, O, U)
# at even indices. Indices start at 0.
#
# For example:
#   count_upper('aBCdEf')    # returns 1
#   count_upper('abcdefg')   # returns 0
#   count_upper('dBBE')      # returns 0
sub count_upper {
    my ($s) = @_;
    my $count = 0;
    for (my $i = 0; $i < length($s); $i += 2) {
        $count++ if index('AEIOU', substr($s, $i, 1)) >= 0;
    }
    return $count;
}

1;
