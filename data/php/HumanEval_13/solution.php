<?php

declare(strict_types=1);

/**
 * Returns the greatest common divisor of two integers $a and $b.
 *
 * Examples:
 *
 *     greatest_common_divisor(3, 5);   // 1
 *     greatest_common_divisor(25, 15); // 5
 *
 * @param int $a The first integer.
 * @param int $b The second integer.
 *
 * @return int The greatest common divisor of $a and $b.
 */
function greatest_common_divisor(int $a, int $b): int
{
    while ($b !== 0) {
        [$a, $b] = [$b, $a % $b];
    }

    return abs($a);
}
