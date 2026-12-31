package Solution;

use strict;
use warnings;

# words_string($s)
#
# You will be given a string of words separated by commas or spaces. Your task
# is to split the string into words and return a reference to an array of the
# words.
#
# For example:
#   words_string("Hi, my name is John")
#       # returns ["Hi", "my", "name", "is", "John"]
#   words_string("One, two, three, four, five, six")
#       # returns ["One", "two", "three", "four", "five", "six"]
sub words_string {
    my ($s) = @_;
    # Any whitespace separates words, including the separators \x1c to \x1f.
    return [ grep { length } split /[\s,\x1c-\x1f]+/u, $s ];
}

1;
