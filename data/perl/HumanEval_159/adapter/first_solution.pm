package Solution;

use strict;
use warnings;

# eat($number, $need, $remaining)
#
# You're a hungry rabbit, and you already have eaten a certain number of
# carrots, but now you need to eat more carrots to complete the day's meals.
# Return a reference to an array of two integers:
#
#     [ total number of eaten carrots after your meals,
#       the number of carrots left after your meals ]
#
# If there are not enough remaining carrots, you will eat all remaining
# carrots, but will still be hungry.
#
# Examples:
#     eat(5, 6, 10)     # [11, 4]
#     eat(4, 8, 9)      # [12, 1]
#     eat(1, 10, 10)    # [11, 0]
#     eat(2, 11, 5)     # [7, 0]
#
# Parameters:
#     $number    - integer, the number of carrots that you have eaten.
#     $need      - integer, the number of carrots that you need to eat.
#     $remaining - integer, the number of remaining carrots that exist in stock.
#
# Constraints:
#     0 <= $number <= 1000
#     0 <= $need <= 1000
#     0 <= $remaining <= 1000
#
# Have fun :)
sub eat {
    my ($number, $need, $remaining) = @_;
    my $eaten = $need < $remaining ? $need : $remaining;
    return [ $number + $eaten, $remaining - $eaten ];
}

1;
