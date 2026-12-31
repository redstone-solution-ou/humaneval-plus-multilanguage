package Solution;

use strict;
use warnings;

# is_bored($s)
#
# You'll be given a string of words, and your task is to count the number
# of boredoms. A boredom is a sentence that starts with the word "I".
# Sentences are delimited by '.', '?' or '!'.
#
# For example:
#
#   is_bored("Hello world");    # 0
#   is_bored("The sky is blue. The sun is shining. I love this weather");    # 1
sub is_bored {
    my ($s) = @_;
    # Each sentence is trimmed before the test of its first word.
    my @sentences = split /[.?!]/, $s;
    return scalar grep { /^[\s\x{1c}-\x{1f}]*I /u } @sentences;
}

1;
