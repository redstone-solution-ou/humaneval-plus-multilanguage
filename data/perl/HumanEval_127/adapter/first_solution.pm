package Solution;

use strict;
use warnings;

# Returns true if the integer $n is a prime number.
sub _is_prime {
    my ($n) = @_;
    return 0 if $n < 2;
    return 1 if $n < 4;
    return 0 if $n % 2 == 0;
    for (my $d = 3; $d * $d <= $n; $d += 2) {
        return 0 if $n % $d == 0;
    }
    return 1;
}

# intersection($interval1, $interval2)
#
# You are given two intervals, where each interval is a reference to an array
# of two integers. For example, $interval = [$start, $end] = [1, 2].
# The given intervals are closed, which means that the interval [$start, $end]
# includes both $start and $end.
# For each given interval, it is assumed that its start is less than or equal
# to its end.
#
# Your task is to determine whether the length of the intersection of these
# two intervals is a prime number.
# For example, the intersection of the intervals [1, 3] and [2, 4] is [2, 3],
# whose length is 1, which is not a prime number.
#
# If the length of the intersection is a prime number, return "YES",
# otherwise return "NO".
# If the two intervals don't intersect, return "NO".
#
# Examples:
#   intersection([1, 2], [2, 3])      # returns "NO"
#   intersection([-1, 1], [0, 4])     # returns "NO"
#   intersection([-3, -1], [-5, 5])   # returns "YES"
sub intersection {
    my ($interval1, $interval2) = @_;
    my ($start1, $end1) = @$interval1;
    my ($start2, $end2) = @$interval2;

    my $start = $start1 > $start2 ? $start1 : $start2;
    my $end   = $end1 < $end2     ? $end1   : $end2;

    return _is_prime($end - $start) ? "YES" : "NO";
}

1;
