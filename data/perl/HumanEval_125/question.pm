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
    die "not implemented\n";
}

1;
