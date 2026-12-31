package Solution;
use strict;
use warnings;

# longest($strings)
#
# Takes a reference to an array of strings and returns the longest string.
# If several strings share the greatest length, returns the first of them.
# Returns undef if the array is empty.
#
# The strings are decoded character strings and may contain non-ASCII text.
# Length is counted in characters (Unicode code points), not in bytes or
# UTF-16 units.
#
# Examples:
#   longest([])                    # returns undef
#   longest(['a', 'b', 'c'])       # returns 'a'
#   longest(['a', 'bb', 'ccc'])    # returns 'ccc'
sub longest {
    my ($strings) = @_;
    die "not implemented\n";
}

1;
