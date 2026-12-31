package Solution;

use strict;
use warnings;

# split_words($txt)
#
# Given a string of words, return a reference to an array of the words split
# on whitespace. If the text contains no space character (' '), split on
# commas ',' instead. Empty words are never part of the result.
#
# If the text contains neither spaces nor commas, return the number (a plain
# integer) of lower-case letters with an odd order in the alphabet, where
# 'a' has order 0, 'b' has order 1, ... 'z' has order 25.
#
# Examples:
#   split_words("Hello world!")  # returns ["Hello", "world!"]
#   split_words("Hello,world!")  # returns ["Hello", "world!"]
#   split_words("abcdef")        # returns 3
sub split_words {
    my ($txt) = @_;

    if (index($txt, ' ') >= 0) {
        return [ grep { length } split /\s+/u, $txt ];
    }
    if (index($txt, ',') >= 0) {
        return [ grep { length } split /[\s,]+/u, $txt ];
    }

    my $count = ($txt =~ tr/bdfhjlnprtvxz//);
    return $count;
}

1;
