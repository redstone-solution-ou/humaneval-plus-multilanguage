package Solution;

use strict;
use warnings;

use Math::BigInt;

# sum_squares($lst)
#
# Takes a reference to an array of integers. Each entry whose index (counting
# from 0) is a multiple of 3 is squared, and each entry whose index is a
# multiple of 4 and not a multiple of 3 is cubed. Entries whose indexes are not
# a multiple of 3 or 4 are left unchanged. Returns the sum of all the resulting
# entries.
#
# The entries are native 64-bit integers, but the sum can exceed the 64-bit
# range, so the exact result is returned as a Math::BigInt object.
#
# Examples:
#   sum_squares([1, 2, 3])            # returns Math::BigInt->new("6")
#   sum_squares([])                   # returns Math::BigInt->new("0")
#   sum_squares([-1, -5, 2, -1, -5])  # returns Math::BigInt->new("-126")
sub sum_squares {
    my ($lst) = @_;
    my $sum = Math::BigInt->new(0);
    for my $i (0 .. $#$lst) {
        my $term = Math::BigInt->new($lst->[$i]);
        if ($i % 3 == 0) {
            $term->bpow(2);
        }
        elsif ($i % 4 == 0) {
            $term->bpow(3);
        }
        $sum->badd($term);
    }
    return $sum;
}

1;
