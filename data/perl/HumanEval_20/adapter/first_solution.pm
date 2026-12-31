package Solution;
use strict;
use warnings;

# find_closest_elements($numbers)
#
# From a supplied array reference of numbers (of length at least two), select
# the two that are the closest to each other and return them as an array
# reference in order: [smaller number, larger number].
#
# If several pairs are equally close, return the pair that comes first when the
# pairs of positions ($i, $j), $i < $j, are ordered by $i and then by $j.
#
#   find_closest_elements([1.0, 2.0, 3.0, 4.0, 5.0, 2.2])  # [2.0, 2.2]
#   find_closest_elements([1.0, 2.0, 3.0, 4.0, 5.0, 2.0])  # [2.0, 2.0]
sub find_closest_elements {
    my ($numbers) = @_;
    my ($best, $closest);
    for my $i (0 .. $#$numbers - 1) {
        for my $j ($i + 1 .. $#$numbers) {
            my ($x, $y) = ($numbers->[$i], $numbers->[$j]);
            my $distance = abs($x - $y);
            if (!defined $best || $distance < $best) {
                $best    = $distance;
                $closest = $x <= $y ? [$x, $y] : [$y, $x];
            }
        }
    }
    return $closest;
}

1;
