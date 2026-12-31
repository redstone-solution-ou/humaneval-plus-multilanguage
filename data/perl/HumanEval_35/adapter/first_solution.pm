package Solution;

use strict;
use warnings;

# Returns the maximum element of the list of numbers $numbers (an array
# reference).
#
#   max_element([1, 2, 3])                              # 3
#   max_element([5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10])  # 123
sub max_element {
    my ($numbers) = @_;
    my $max = $numbers->[0];
    for my $n (@$numbers) {
        $max = $n if $n > $max;
    }
    return $max;
}

1;
