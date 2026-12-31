package Solution;

use strict;
use warnings;

# is_happy($s)
#
# You are given a string $s.
# Your task is to check whether the string is happy or not.
# A string is happy if its length is at least 3 and every 3 consecutive
# letters are distinct.
#
# Returns a true value if the string is happy, and a false value otherwise.
#
# For example:
#   is_happy("a")     # false
#   is_happy("aa")    # false
#   is_happy("abcd")  # true
#   is_happy("aabb")  # false
#   is_happy("adb")   # true
#   is_happy("xyy")   # false
sub is_happy {
    my ($s) = @_;
    my @chars = split //, $s;
    return !!0 if @chars < 3;
    for my $i (0 .. $#chars - 2) {
        my ($x, $y, $z) = @chars[$i .. $i + 2];
        return !!0 if $x eq $y || $y eq $z || $x eq $z;
    }
    return !!1;
}

1;
