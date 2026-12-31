package Solution;

use strict;
use warnings;

use List::Util ();

# Takes a string $s and returns the sum of the ASCII codes of its
# uppercase characters only.
#
# Examples:
#     digit_sum("")         # => 0
#     digit_sum("abAB")     # => 131
#     digit_sum("abcCd")    # => 67
#     digit_sum("helloE")   # => 69
#     digit_sum("woArBld")  # => 131
#     digit_sum("aAaaaXa")  # => 153
sub digit_sum {
    my ($s) = @_;
    return List::Util::sum0(map { ord($_) } $s =~ /\p{Uppercase}/g);
}

1;
