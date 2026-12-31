package Solution;

use strict;
use warnings;

# monotonic($numbers)
#
# Takes a reference to an array of numbers. Returns true if the elements are
# monotonically increasing or decreasing, and false otherwise. Equal
# neighbours are allowed in both directions.
#
#   monotonic([1, 2, 4, 20])     # true
#   monotonic([1, 20, 4, 10])    # false
#   monotonic([4, 1, 0, -10])    # true
sub monotonic {
    my ($numbers) = @_;
    my ($increasing, $decreasing) = (!!1, !!1);
    for my $i (1 .. $#$numbers) {
        my $order = $numbers->[$i - 1] <=> $numbers->[$i];
        $increasing = !!0 if $order > 0;
        $decreasing = !!0 if $order < 0;
    }
    return $increasing || $decreasing;
}

1;
