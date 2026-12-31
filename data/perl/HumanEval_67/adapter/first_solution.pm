package Solution;

use strict;
use warnings;
use feature 'signatures';

# fruit_distribution($s, $n)
#
# You are given a string that states the number of apples and the number of
# oranges in a basket of fruit. The basket contains only apples, oranges and
# mangoes. Given that string $s and an integer $n, the total number of fruits
# in the basket, return the number of mangoes in the basket.
#
# Examples:
#
#   fruit_distribution("5 apples and 6 oranges", 19)     # 19 - 5 - 6 = 8
#   fruit_distribution("0 apples and 1 oranges", 3)      # 3 - 0 - 1 = 2
#   fruit_distribution("2 apples and 3 oranges", 100)    # 100 - 2 - 3 = 95
#   fruit_distribution("100 apples and 1 oranges", 120)  # 120 - 100 - 1 = 19
sub fruit_distribution ($s, $n) {
    my $mangoes = $n;
    $mangoes -= $_ for $s =~ /[0-9]+/g;
    return $mangoes;
}

1;
