package Solution;

use strict;
use warnings;

# encode($message)
#
# Takes a message (a string) and returns it encoded as follows: the case of
# all letters is swapped, and each vowel in the message is replaced with the
# letter that appears 2 places ahead of that vowel in the English alphabet.
# Assume only letters (spaces, as in the second example, are left unchanged).
#
# Examples:
#   encode('test')                 # returns 'TGST'
#   encode('This is a message')    # returns 'tHKS KS C MGSSCGG'
sub encode {
    my ($message) = @_;
    $message =~ tr/a-zA-Z/A-Za-z/;
    $message =~ tr/aeiouAEIOU/cgkqwCGKQW/;
    return $message;
}

1;
