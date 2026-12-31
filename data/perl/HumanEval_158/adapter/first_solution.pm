package Solution;

use strict;
use warnings;

# Returns the number of distinct characters in a string.
sub _count_unique {
    my ($word) = @_;
    my %seen;
    $seen{$_} = 1 for split //, $word;
    return scalar keys %seen;
}

# find_max($words)
#
# Takes a reference to a non-empty array of strings and returns the word with
# the maximum number of unique characters. If several words have the maximum
# number of unique characters, returns the one that comes first in
# lexicographical order (by code point, as with "cmp").
#
#   find_max(["name", "of", "string"])    # returns "string"
#   find_max(["name", "enam", "game"])    # returns "enam"
#   find_max(["aaaaaaa", "bb", "cc"])     # returns "aaaaaaa"
sub find_max {
    my ($words) = @_;
    my ($best, $best_count);
    for my $word (@$words) {
        my $count = _count_unique($word);
        if (!defined $best
            || $count > $best_count
            || ($count == $best_count && $word lt $best)) {
            ($best, $best_count) = ($word, $count);
        }
    }
    return $best;
}

1;
