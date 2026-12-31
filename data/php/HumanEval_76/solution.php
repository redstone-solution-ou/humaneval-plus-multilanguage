<?php

declare(strict_types=1);

use BcMath\Number;

/**
 * Returns true if the integer $x is a simple power of $n, and false in other cases.
 *
 * $x is a simple power of $n if $n ** $k == $x for some integer $k >= 0.
 * Both numbers are integers (scale 0) of any size, and they can be negative or zero.
 *
 * For example:
 *
 *     is_simple_power(new Number(1), new Number(4)); // true
 *     is_simple_power(new Number(2), new Number(2)); // true
 *     is_simple_power(new Number(8), new Number(2)); // true
 *     is_simple_power(new Number(3), new Number(2)); // false
 *     is_simple_power(new Number(3), new Number(1)); // false
 *     is_simple_power(new Number(5), new Number(3)); // false
 */
function is_simple_power(Number $x, Number $n): bool
{
    if ($x == 1) {
        return true;
    }
    // The powers of 0, 1 and -1 are only 1 and the base itself.
    if ($n == 0 || $n == 1 || $n == -1) {
        return $x == $n;
    }
    if ($x == 0) {
        return false;
    }

    // Here |n| >= 2 and x != 0, so |x| decreases at each exact division.
    while ($x != 1) {
        [$quotient, $remainder] = $x->divmod($n);
        if ($remainder != 0) {
            return false;
        }
        $x = $quotient;
    }

    return true;
}
