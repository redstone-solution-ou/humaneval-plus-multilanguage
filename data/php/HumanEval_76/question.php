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
    throw new \LogicException("not implemented");
}
