package Solution;

use strict;
use warnings;

# all_prefixes($string)
#
# Returns a reference to an array of all the prefixes of $string, from the
# shortest to the longest. The empty prefix is not included, so the result
# for the empty string is a reference to an empty array.
#
# $string is a string of characters: a character is a Unicode code point,
# not a byte or a UTF-16 unit.
#
#   all_prefixes('abc')    # ['a', 'ab', 'abc']
sub all_prefixes {
    my ($string) = @_;
    return [ map { substr($string, 0, $_) } 1 .. length($string) ];
}

1;
