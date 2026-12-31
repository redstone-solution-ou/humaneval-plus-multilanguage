package Solution;

use strict;
use warnings;

# factorize($n)
#
# Returns a reference to an array of the prime factors of the integer $n
# ($n >= 2), in order from smallest to largest.
# Each factor is listed as many times as it appears in the factorization,
# so the product of all the factors is equal to $n.
#
#   factorize(8)     # [2, 2, 2]
#   factorize(25)    # [5, 5]
#   factorize(70)    # [2, 5, 7]
sub factorize {
    my ($n) = @_;
    my @factors;
    my $d = 2;
    while ($d <= $n / $d) {
        if ($n % $d == 0) {
            push @factors, $d;
            {
                use integer;
                $n = $n / $d;
            }
        }
        else {
            $d += $d == 2 ? 1 : 2;
        }
    }
    push @factors, $n if $n > 1;
    return \@factors;
}

1;
