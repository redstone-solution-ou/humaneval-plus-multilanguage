package Solution;

use strict;
use warnings;

use B ();

# double_the_difference($numbers)
#
# Given a reference to an array of numbers, return the sum of the squares of
# the numbers in the array that are odd. Ignore numbers that are negative or
# not integers.
#
# A number is an integer only when its scalar holds an integer value (IV): a
# floating-point number (NV) is not an integer, even with an integral value.
# For example 1.0 and 3.0 are ignored, as 3.5 is.
#
#   double_the_difference([1, 3, 2, 0])   # 1 + 9 + 0 + 0 = 10
#   double_the_difference([-1, -2, 0])    # 0
#   double_the_difference([9, -2])        # 81
#   double_the_difference([0])            # 0
#
# If the array is empty, return 0.
sub double_the_difference {
    my ($numbers) = @_;
    my $sum = 0;
    for my $n (@$numbers) {
        # An integer is a scalar that holds an integer value (IV) and no
        # floating-point value (NV): the flags are read before any arithmetic.
        my $flags = B::svref_2object(\$n)->FLAGS;
        next unless ($flags & B::SVf_IOK) && !($flags & B::SVf_NOK);
        next if $n <= 0;
        $sum += $n * $n if $n % 2 == 1;
    }
    return $sum;
}

1;
