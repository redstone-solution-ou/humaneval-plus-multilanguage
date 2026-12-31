package Solution;

use strict;
use warnings;

# prime_length($string)
#
# Takes a string and returns a true value if the length of the string
# (in characters) is a prime number, or a false value otherwise.
#
# Examples:
#
#   prime_length("Hello")      # true
#   prime_length("abcdcba")    # true
#   prime_length("kittens")    # true
#   prime_length("orange")     # false
#
sub prime_length {
    my ($string) = @_;
    my $n = length $string;
    return !!0 if $n < 2;
    for (my $d = 2; $d * $d <= $n; $d++) {
        return !!0 if $n % $d == 0;
    }
    return !!1;
}

1;
