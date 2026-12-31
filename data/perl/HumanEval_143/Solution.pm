package Solution;

use strict;
use warnings;

# Return true if the integer $n is a prime number.
sub _is_prime {
    my ($n) = @_;
    return 0 if $n < 2;
    for (my $d = 2; $d * $d <= $n; $d++) {
        return 0 if $n % $d == 0;
    }
    return 1;
}

# words_in_sentence($sentence)
#
# Given a string $sentence that contains some words separated by a space,
# return a string that contains the words from the original sentence whose
# lengths are prime numbers. The order of the words in the new string is the
# same as in the original one, and the words are separated by a single space.
#
# Example 1:
#     words_in_sentence("This is a test")          # returns "is"
#
# Example 2:
#     words_in_sentence("lets go for swimming")    # returns "go for"
#
# Constraints:
#     * 1 <= length($sentence) <= 100
#     * $sentence contains only letters and the spaces between the words
sub words_in_sentence {
    my ($sentence) = @_;
    return join ' ', grep { _is_prime(length $_) } split ' ', $sentence;
}

1;
