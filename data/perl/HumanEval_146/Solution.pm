package Solution;

use strict;
use warnings;

# special_filter($nums)
#
# Takes a reference to an array of integers and returns the number of
# elements that are greater than 10 and whose first and last digits are
# both odd (1, 3, 5, 7, 9).
#
# For example:
#   special_filter([15, -73, 14, -15])          # => 1
#   special_filter([33, -2, -3, 45, 21, 109])   # => 2
sub special_filter {
    my ($nums) = @_;
    my $count = grep { $_ > 10 && /\A[13579][0-9]*[13579]\z/ } @$nums;
    return $count;
}

1;
