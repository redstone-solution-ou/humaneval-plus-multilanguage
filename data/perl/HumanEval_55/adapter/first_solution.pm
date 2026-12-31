package Solution;

use strict;
use warnings;
use feature 'signatures';

# Return the $n-th Fibonacci number.
#
#   fib(10)    # 55
#   fib(1)     # 1
#   fib(8)     # 21
sub fib ($n) {
    my ($current, $next) = (0, 1);
    for (1 .. $n) {
        ($current, $next) = ($next, $current + $next);
    }
    return $current;
}

1;
