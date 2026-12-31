<?php

declare(strict_types=1);

use BcMath\Number;

/**
 * Add two integers $x and $y of arbitrary size.
 *
 * Examples:
 *
 *     echo add(new Number(2), new Number(3)); // 5
 *     echo add(new Number(5), new Number(7)); // 12
 *
 * @param Number $x an integer (scale 0)
 * @param Number $y an integer (scale 0)
 *
 * @return Number the exact sum of $x and $y (scale 0)
 */
function add(Number $x, Number $y): Number
{
    throw new \LogicException("not implemented");
}
