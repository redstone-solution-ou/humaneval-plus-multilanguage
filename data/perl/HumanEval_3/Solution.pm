package Solution;
use strict;
use warnings;

# below_zero($operations)
#
# You're given a reference to an array of deposit and withdrawal operations
# (integers) on a bank account that starts with a zero balance. Your task is to
# detect if at any point the balance of the account falls below zero, and at
# that point the function should return a true value. Otherwise it should return
# a false value.
#
#   below_zero([1, 2, 3]);        # false
#   below_zero([1, 2, -4, 5]);    # true
sub below_zero {
    my ($operations) = @_;
    my $balance = 0;
    for my $operation (@$operations) {
        $balance += $operation;
        return !!1 if $balance < 0;
    }
    return !!0;
}

1;
