package Solution;

use strict;
use warnings;

# check_if_last_char_is_a_letter($txt)
#
# Returns true if the last character of the string $txt is an alphabetical
# character (an ASCII letter, A-Z or a-z) and is not a part of a word, and
# false otherwise.
#
# Note: a "word" is a group of characters separated by a space (" ").
#
# Examples:
#
#   check_if_last_char_is_a_letter("apple pie")     # false
#   check_if_last_char_is_a_letter("apple pi e")    # true
#   check_if_last_char_is_a_letter("apple pi e ")   # false
#   check_if_last_char_is_a_letter("")              # false
sub check_if_last_char_is_a_letter {
    my ($txt) = @_;
    return scalar($txt =~ /(?:\A|[ ])[A-Za-z]\z/);
}

1;
