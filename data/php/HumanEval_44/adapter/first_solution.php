<?php

declare(strict_types=1);

/**
 * Converts the non-negative integer $x to the numerical base $base.
 *
 * Returns the string representation of the number after the conversion.
 * The base is at least 2 and less than 10.
 *
 * Examples:
 *
 *     change_base(8, 3); // "22"
 *     change_base(8, 2); // "1000"
 *     change_base(7, 2); // "111"
 *
 * @param int $x    the number to convert
 * @param int $base the target base
 *
 * @return string the digits of $x in base $base
 */
function change_base(int $x, int $base): string
{
    if ($x === 0) {
        return "0";
    }

    $digits = "";
    while ($x > 0) {
        $digits = ($x % $base) . $digits;
        $x = intdiv($x, $base);
    }

    return $digits;
}
