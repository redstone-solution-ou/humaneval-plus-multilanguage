package Solution;

use strict;
use warnings;

use Math::BigInt;

# even_odd_count($num)
#
# Given an integer $num (a Math::BigInt object, possibly negative), return a
# reference to an array of two integers: the number of even digits and the
# number of odd digits of $num, in that order.
#
# Examples:
#   even_odd_count(Math::BigInt->new("-12"))  # => [1, 1]
#   even_odd_count(Math::BigInt->new("123"))  # => [1, 2]
sub even_odd_count {
    my ($num) = @_;
    my $digits = "$num";
    my $even = ($digits =~ tr/02468//);
    my $odd  = ($digits =~ tr/13579//);
    return [$even, $odd];
}

1;
