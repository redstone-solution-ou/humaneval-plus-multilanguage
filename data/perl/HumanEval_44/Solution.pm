package Solution;

use strict;
use warnings;

# change_base($x, $base)
#
# Change the numerical base of the non-negative integer $x to $base.
# Returns the string representation of the number after the conversion.
# $base is an integer from 2 to 9.
#
#   change_base(8, 3)    # returns "22"
#   change_base(8, 2)    # returns "1000"
#   change_base(7, 2)    # returns "111"
sub change_base {
    my ($x, $base) = @_;
    return "0" if $x == 0;

    my $digits = "";
    while ($x > 0) {
        my $digit = $x % $base;
        $digits = $digit . $digits;
        $x = ($x - $digit) / $base;
    }
    return $digits;
}

1;
