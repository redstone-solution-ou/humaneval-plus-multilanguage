package Solution;

use strict;
use warnings;
use feature qw(signatures unicode_strings);

# Given a string, find out how many distinct characters (regardless of case)
# it consists of.
#
# $string is a string of decoded characters: a character is a Unicode code
# point, not a byte or a UTF-16 unit. Case is ignored by lowercasing the
# string with the Unicode rules of lc; the result is the number of distinct
# code points in the lowercased string.
#
# Returns an integer.
#
#   count_distinct_characters('xyzXYZ')   # 3
#   count_distinct_characters('Jerry')    # 4
sub count_distinct_characters ($string) {
    my %seen = map { $_ => 1 } split //, lc $string;
    return scalar keys %seen;
}

1;
