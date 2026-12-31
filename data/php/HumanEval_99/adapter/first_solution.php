<?php

declare(strict_types=1);

/**
 * Returns the integer closest to the number that a string represents.
 *
 * If the number is equidistant from two integers, it is rounded away from zero.
 * The result is exact, whatever the size of the number.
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
 * @param string $value a number in decimal notation, with an optional sign,
 *                      fractional part and exponent
 *
 * @return \BcMath\Number the closest integer
 */
function closest_integer(string $value): \BcMath\Number
{
    $pattern = '/^\s*([+-]?)(\d*)\.?(\d*)(?:[eE]([+-]?\d+))?\s*$/D';
    if (preg_match($pattern, $value, $m) !== 1 || $m[2] . $m[3] === '') {
        throw new \ValueError("not a decimal number: $value");
    }

    // The number is 0.DIGITS, with the decimal point moved $point places right.
    $digits = $m[2] . $m[3];
    $point = strlen($m[2]) + (int) ($m[4] ?? '0');
    if ($point < 0) {
        return new \BcMath\Number('0');
    }

    $integer = str_pad(substr($digits, 0, $point), $point, '0');
    $result = new \BcMath\Number($integer === '' ? '0' : $integer);

    // The first digit after the point decides the rounding of the magnitude.
    if ((int) ($digits[$point] ?? '0') >= 5) {
        $result = $result->add(1);
    }

    return $m[1] === '-' ? $result->mul(-1) : $result;
}
