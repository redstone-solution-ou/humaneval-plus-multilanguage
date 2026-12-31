package Solution;

use strict;
use warnings;

# filter_by_prefix($strings, $prefix)
#
# Filter a list of strings, keeping only the ones that start with a given
# prefix.
#
# $strings is a reference to an array of strings, and $prefix is a string.
# Returns a reference to a new array with the matching strings, in their
# original order.
#
# The strings are character strings and can hold non-ASCII text: a character
# is a Unicode code point, not a byte or a UTF-16 unit.
#
#   filter_by_prefix([], 'a')
#   # => []
#   filter_by_prefix(['abc', 'bcd', 'cde', 'array'], 'a')
#   # => ['abc', 'array']
sub filter_by_prefix {
    my ($strings, $prefix) = @_;
    my $length = length $prefix;
    return [ grep { substr($_, 0, $length) eq $prefix } @$strings ];
}

1;
