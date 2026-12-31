package Solution;

use strict;
use warnings;

# anti_shuffle($s)
#
# Takes a string and returns an ordered version of it.
#
# The ordered version of a string is a string where each word (words are
# separated by spaces) is replaced by a new word whose characters are
# arranged in ascending order of their ASCII value.
#
# Note: keep the order of the words and the blank spaces in the sentence.
#
# For example:
#   anti_shuffle("Hi")             returns "Hi"
#   anti_shuffle("hello")          returns "ehllo"
#   anti_shuffle("Hello World!!!") returns "Hello !!!Wdlor"
sub anti_shuffle {
    my ($s) = @_;
    my @words = split / /, $s, -1;
    my @sorted;
    for my $word (@words) {
        push @sorted, join('', sort { $a cmp $b } split(//, $word));
    }
    return join(' ', @sorted);
}

1;
