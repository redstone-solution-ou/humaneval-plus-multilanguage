package Solution;

use strict;
use warnings;

# has_close_elements($numbers, $threshold)
#
# Check if, in the given list of numbers (an array reference), any two
# numbers are closer to each other than the given threshold.
# Returns a true value if so, and a false value otherwise.
#
#   has_close_elements([1.0, 2.0, 3.0], 0.5)                   # false
#   has_close_elements([1.0, 2.8, 3.0, 4.0, 5.0, 2.0], 0.3)    # true
sub has_close_elements {
    my ($numbers, $threshold) = @_;
    for my $i (0 .. $#$numbers) {
        for my $j ($i + 1 .. $#$numbers) {
            return !!1 if abs($numbers->[$i] - $numbers->[$j]) < $threshold;
        }
    }
    return !!0;
}

1;
