package Solution;

use strict;
use warnings;

# next_smallest($numbers)
#
# Takes a reference to an array of integers and returns the 2nd smallest
# element of the array. Equal elements count only once.
# Returns undef if there is no such element.
#
#   next_smallest([1, 2, 3, 4, 5])    # 2
#   next_smallest([5, 1, 4, 3, 2])    # 2
#   next_smallest([])                 # undef
#   next_smallest([1, 1])             # undef
sub next_smallest {
    my ($numbers) = @_;
    my ($first, $second);
    for my $n (@$numbers) {
        if (!defined $first || $n < $first) {
            ($first, $second) = ($n, $first);
        }
        elsif ($n > $first && (!defined $second || $n < $second)) {
            $second = $n;
        }
    }
    return $second;
}

1;
