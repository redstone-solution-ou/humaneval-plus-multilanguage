package Solution;

use strict;
use warnings;

# Filter a list of strings (an array reference), and keep only the ones that
# contain the given substring. The substring is literal text, not a pattern.
# Returns an array reference, with the strings in their original order.
#
#   filter_by_substring([], "a")
#   # => []
#   filter_by_substring(["abc", "bacd", "cde", "array"], "a")
#   # => ["abc", "bacd", "array"]
sub filter_by_substring {
    my ($strings, $substring) = @_;
    return [ grep { index($_, $substring) >= 0 } @$strings ];
}

1;
