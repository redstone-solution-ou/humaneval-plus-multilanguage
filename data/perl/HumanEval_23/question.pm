package Solution;

use strict;
use warnings;

# strlen($string)
#
# Return the length of the given string.
#
# $string is a string of characters: the length is the number of Unicode
# code points, not the number of bytes or of UTF-16 units.
#
#   strlen('')         # 0
#   strlen('abc')      # 3
#   strlen("\x{e9}")   # 1
sub strlen {
    my ($string) = @_;
    die "not implemented\n";
}

1;
