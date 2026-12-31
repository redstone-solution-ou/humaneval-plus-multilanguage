package Solution;

use strict;
use warnings;

# string_sequence($n)
#
# Return a string containing the space-delimited integers from 0 up to $n,
# inclusive.
#
#   string_sequence(0)    # returns "0"
#   string_sequence(5)    # returns "0 1 2 3 4 5"
#
sub string_sequence {
    my ($n) = @_;
    return join ' ', 0 .. $n;
}

1;
