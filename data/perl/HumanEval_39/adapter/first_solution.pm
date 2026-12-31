package Solution;

use strict;
use warnings;

my @SMALL_PRIMES = (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37);

# ($x * $y) % $m without overflow, for 0 < $m < 2**63.
sub _mul_mod {
    my ($x, $y, $m) = @_;
    my $result = 0;
    $x %= $m;
    while ($y > 0) {
        $result = ($result + $x) % $m if $y & 1;
        $x = ($x + $x) % $m;
        $y >>= 1;
    }
    return $result;
}

# ($base ** $exp) % $m, for 0 < $m < 2**63.
sub _pow_mod {
    my ($base, $exp, $m) = @_;
    my $result = 1;
    $base %= $m;
    while ($exp > 0) {
        $result = _mul_mod($result, $base, $m) if $exp & 1;
        $base = _mul_mod($base, $base, $m);
        $exp >>= 1;
    }
    return $result;
}

# Miller-Rabin test; these bases make it deterministic for 64-bit integers.
sub _is_prime {
    my ($k) = @_;
    return 0 if $k < 2;
    for my $p (@SMALL_PRIMES) {
        return 1 if $k == $p;
        return 0 if $k % $p == 0;
    }

    my $d = $k - 1;
    my $s = 0;
    while (($d & 1) == 0) {
        $d >>= 1;
        $s++;
    }

    BASE: for my $p (@SMALL_PRIMES) {
        my $x = _pow_mod($p, $d, $k);
        next BASE if $x == 1 || $x == $k - 1;
        for (2 .. $s) {
            $x = _mul_mod($x, $x, $k);
            next BASE if $x == $k - 1;
        }
        return 0;
    }
    return 1;
}

# prime_fib($n) returns the $n-th number (counting from 1) that is both a
# Fibonacci number and a prime number.
#
# $n is a positive integer, small enough that the result fits in a signed
# 64-bit integer.
#
#   prime_fib(1)    # 2
#   prime_fib(2)    # 3
#   prime_fib(3)    # 5
#   prime_fib(4)    # 13
#   prime_fib(5)    # 89
sub prime_fib {
    my ($n) = @_;
    my ($current, $next) = (1, 2);
    my $count = 0;
    while (1) {
        ($current, $next) = ($next, $current + $next);
        $count++ if _is_prime($current);
        return $current if $count == $n;
    }
}

1;
