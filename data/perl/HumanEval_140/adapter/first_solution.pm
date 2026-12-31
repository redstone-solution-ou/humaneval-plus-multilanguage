package Solution;

use strict;
use warnings;

# fix_spaces($text)
#
# Given a string $text, return a copy of it with all spaces replaced by
# underscores. If the string has more than 2 consecutive spaces, replace
# that whole run of consecutive spaces with a single "-" instead.
#
# Only the space character (U+0020) counts as a space; every other character
# is kept as it is. $text is a string of characters (Unicode code points),
# not of encoded bytes, and it may have non-ASCII text. The result is a string
# of characters too.
#
#   fix_spaces("Example")       # returns "Example"
#   fix_spaces("Example 1")     # returns "Example_1"
#   fix_spaces(" Example 2")    # returns "_Example_2"
#   fix_spaces(" Example   3")  # returns "_Example-3"
sub fix_spaces {
    my ($text) = @_;
    $text =~ s/(\x20+)/length($1) > 2 ? '-' : '_' x length($1)/ge;
    return $text;
}

1;
