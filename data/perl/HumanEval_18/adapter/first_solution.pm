package Solution;

use strict;
use warnings;

# how_many_times($string, $substring)
#
# Find how many times a given substring can be found in the original string.
# Count overlapping cases.
#
#   how_many_times('', 'a')        # returns 0
#   how_many_times('aaa', 'a')     # returns 3
#   how_many_times('aaaa', 'aa')   # returns 3
sub how_many_times {
    my ($string, $substring) = @_;
    my $len   = length $substring;
    my $count = 0;
    for my $i (0 .. length($string) - $len) {
        $count++ if substr($string, $i, $len) eq $substring;
    }
    return $count;
}

1;
