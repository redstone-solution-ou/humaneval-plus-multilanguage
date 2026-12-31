package Solution;

use strict;
use warnings;

# split_words($txt)
#
# Given a string of words, return a reference to an array of the words split
# on whitespace. If the text contains no whitespace, split on commas ','
# instead.
#
# If the text contains no commas either, return the number (a plain
# integer) of lower-case letters with an odd order in the alphabet, where
# 'a' has order 0, 'b' has order 1, ... 'z' has order 25.
#
# Examples:
#   split_words("Hello world!")  # returns ["Hello", "world!"]
#   split_words("Hello,world!")  # returns ["Hello", "world!"]
#   split_words("abcdef")        # returns 3
sub split_words {
    my ($txt) = @_;

    if ($txt =~ /[ \n\r\t]/) {
        return [ grep { length } split /[\s\x{1c}-\x{1f}]+/u, $txt ];
    }
    if (index($txt, ',') >= 0) {
        # The words are not empty: adjacent commas give no empty word.
        return [ grep { length } split /,/, $txt, -1 ];
    }

    my $count = ($txt =~ tr/bdfhjlnprtvxz//);
    return $count;
}

1;
