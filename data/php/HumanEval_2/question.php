<?php

declare(strict_types=1);

/**
 * Returns the decimal part of a positive floating point number.
 *
 * A positive floating point number can be decomposed into an integer part
 * (the largest integer not greater than the number) and decimals
 * (the leftover part, always smaller than 1).
 *
 * Example:
 *
 *     truncate_number(3.5); // 0.5
 *
 * @param float $number a positive floating point number
 *
 * @return float the decimal part of the number
 */
function truncate_number(float $number): float
{
    throw new \LogicException("not implemented");
}
