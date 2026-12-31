<?php

declare(strict_types=1);

/**
 * Returns the integer closest to the number that a string represents.
 *
 * If the number is equidistant from two integers, it is rounded away from
 * zero.
 *
 * Examples:
 *
 *     closest_integer("10");   // new \BcMath\Number("10")
 *     closest_integer("15.3"); // new \BcMath\Number("15")
 *
 * Note: rounding away from zero means that if the given number is equidistant
 * from two integers, the one to return is the one that is the farthest from
 * zero. For example, closest_integer("14.5") returns 15 and
 * closest_integer("-14.5") returns -15 (as \BcMath\Number objects).
 *
 * @param string $value a string representing a number
 *
 * @return \BcMath\Number the closest integer
 */
function closest_integer(string $value): \BcMath\Number
{
    throw new \LogicException("not implemented");
}
