package Solution;

use strict;
use warnings;

use Math::BigInt;

# closest_integer($value)
#
# Takes a string $value representing a number and returns the closest
# integer to it, as a Math::BigInt object. If the number is equidistant
# from two integers, round it away from zero.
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
    $exp = (defined $exp ? $exp + 0 : 0) - length($frac);

    # The magnitude is exactly $digits * 10**$exp, in decimal.
    my $digits = $int . $frac;
    $digits =~ s/^0+(?=[0-9])//;
    $digits = '0' if $digits eq '';

    my $result;
    if ($exp >= 0) {
        $result = Math::BigInt->new($digits . ('0' x $exp));
    }
    else {
        my $cut = -$exp;
        $digits = ('0' x ($cut - length($digits) + 1)) . $digits if length($digits) <= $cut;
        my $whole = substr($digits, 0, length($digits) - $cut);
        my $rest  = substr($digits, length($digits) - $cut);
        $result = Math::BigInt->new($whole);
        # Half or more: away from zero.
        $result->binc() if substr($rest, 0, 1) >= 5;
    }
    $result->bneg() if $sign eq '-' && !$result->is_zero();
    return $result;
}

1;
