package Solution;

use strict;
use warnings;

# sorted_list_sum($words)
#
# Takes a reference to an array of strings, removes the strings that have an
# odd length, and returns a reference to a new array with the remaining
# strings in sorted order.
#
# The array always holds strings, never numbers, and it may contain
# duplicates, which are kept.
#
# The result is sorted by ascending length of the strings. Strings of the same
# length are sorted alphabetically (by the standard string comparison, so
# uppercase ASCII letters come before lowercase ones).
#
# Examples:
#   sorted_list_sum(["aa", "a", "aaa"])        # returns ["aa"]
#   sorted_list_sum(["ab", "a", "aaa", "cd"])  # returns ["ab", "cd"]
sub sorted_list_sum {
    my ($words) = @_;
    die "not implemented\n";
}

1;
