package Solution;

use strict;
use warnings;

use Math::BigInt;

# closest_integer($value)
#
# Takes a string $value representing a number and returns the closest
# integer to it, as a Math::BigInt object. The number can be too large for a
# native integer or a double, and the result must be exact. If the number is
# equidistant from two integers, round it away from zero.
#
# Examples:
#
#   closest_integer("10")      # 10
#   closest_integer("15.3")    # 15
#
# Note:
# Rounding away from zero means that if the given number is equidistant
# from two integers, the one you should return is the one that is the
# farthest from zero. For example, closest_integer("14.5") should
# return 15 and closest_integer("-14.5") should return -15.
sub closest_integer {
    my ($value) = @_;

    my ($sign, $int, $frac, $exp) =
        $value =~ /^\s*([+-]?)([0-9]*)\.?([0-9]*)(?:[eE]([+-]?[0-9]+))?\s*$/
        or die "not a number: $value\n";
    die "not a number: $value\n" unless length($int) || length($frac);
    $exp = defined $exp ? $exp + 0 : 0;

    # Apply the exponent by moving digits across the decimal point.
    if ($exp > 0) {
        my $missing = $exp - length($frac);
        $frac .= '0' x $missing if $missing > 0;
        $int  .= substr($frac, 0, $exp, '');
    }
    elsif ($exp < 0) {
        $int  = ('0' x -$exp) . $int;
        $frac = substr($int, $exp, -$exp, '') . $frac;
    }

    # Round the magnitude half up, then restore the sign.
    my $result = Math::BigInt->new(length($int) ? $int : '0');
    $result->binc() if $frac =~ /^[5-9]/;
    $result->bneg() if $sign eq '-';
    return $result;
}

1;
