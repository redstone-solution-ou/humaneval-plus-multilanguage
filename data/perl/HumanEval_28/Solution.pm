package Solution;

use strict;
use warnings;

# concatenate($strings) -> $string
#
# Concatenate a list of strings into a single string.
#
# $strings is a reference to an array of strings. The result is one string
# with all of them, in order. The strings are strings of characters: each
# character is a Unicode code point (not a byte or a UTF-16 unit), and the
# text may be non-ASCII.
#
#   concatenate([])                 # returns ''
#   concatenate(['a', 'b', 'c'])    # returns 'abc'
sub concatenate {
    my ($strings) = @_;
    return join '', @$strings;
}

1;
