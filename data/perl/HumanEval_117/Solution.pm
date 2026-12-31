package Solution;

use strict;
use warnings;

# select_words($s, $n)
#
# Given a string $s and a natural number $n, return a reference to an array
# of all the words of $s that contain exactly $n consonants, in the order in
# which these words appear in $s.
#
# If the string $s is empty, return a reference to an empty array.
#
# Note: you may assume that the input string contains only letters and spaces.
#
# Examples:
#
#   select_words("Mary had a little lamb", 4)   # returns ["little"]
#   select_words("Mary had a little lamb", 3)   # returns ["Mary", "lamb"]
#   select_words("simple white space", 2)       # returns []
#   select_words("Hello world", 4)              # returns ["world"]
#   select_words("Uncle sam", 3)                # returns ["Uncle"]
sub select_words {
    my ($s, $n) = @_;
    return [ grep { _count_consonants($_) == $n } split ' ', $s ];
}

# Number of characters of a word that are not vowels.
sub _count_consonants {
    my ($word) = @_;
    return $word =~ tr/aeiouAEIOU//c;
}

1;
