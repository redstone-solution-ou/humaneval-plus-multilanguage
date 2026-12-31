package Solution;

use strict;
use warnings;

# sum_product($numbers)
#
# For a given reference to an array of integers, return a reference to a
# two-element array that holds the sum and the product of all the integers
# in the array.
# The empty sum should be equal to 0 and the empty product should be equal to 1.
# The sum and the product fit in a signed 64-bit integer.
#
#   sum_product([])            # returns [0, 1]
#   sum_product([1, 2, 3, 4])  # returns [10, 24]
sub sum_product {
    my ($numbers) = @_;
    my $sum     = 0;
    my $product = 1;

    # With a zero in the list the product is 0, even if a partial product
    # would overflow the native integers.
    $product = 0 if grep { $_ == 0 } @$numbers;

    for my $n (@$numbers) {
        $sum += $n;
        $product *= $n if $product != 0;
    }
    return [$sum, $product];
}

1;
