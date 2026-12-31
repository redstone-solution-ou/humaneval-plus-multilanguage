package Solution;

use strict;
use warnings;

use Math::BigInt;
use List::Util qw(sum0);

# Returns the sum of the signed digits of an integer: the first digit takes
# the sign of the number.
sub _signed_digit_sum {
    my ($n) = @_;
    my $text     = "$n";
    my $negative = $text =~ s/^-//;
    my @digits   = split //, $text;
    $digits[0] = -$digits[0] if $negative;
    return sum0(@digits);
}

# count_nums($arr)
#
# Takes a reference to an array of integers and returns the number of
# elements whose sum of digits is > 0.
#
# If a number is negative, then its first signed digit is negative:
# e.g. -123 has the signed digits -1, 2, and 3.
#
# The integers can be arbitrarily large, so each element of the array is a
# Math::BigInt object. The result is a plain integer.
#
# Examples:
#
#   count_nums([])                                            # 0
#   count_nums([map { Math::BigInt->new($_) } -1, 11, -11])   # 1
#   count_nums([map { Math::BigInt->new($_) } 1, 1, 2])       # 3
#
sub count_nums {
    my ($arr) = @_;
    my $count = grep { _signed_digit_sum($_) > 0 } @$arr;
    return $count;
}

1;
