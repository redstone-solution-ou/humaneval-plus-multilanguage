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
    $pattern = '/^\s*([+-]?)(\d*)\.?(\d*)(?:[eE]([+-]?\d+))?\s*$/D';
    if (preg_match($pattern, $value, $m) !== 1 || $m[2] . $m[3] === '') {
        throw new \ValueError("not a decimal number: $value");
    }

    // The decimal digits of the number are exact: move the point by the
    // exponent, and round the digits themselves (no float is involved).
    $digits = $m[2] . $m[3];
    $point = strlen($m[2]) + (int) ($m[4] ?? '0');
    if ($point <= 0) {
        $digits = str_repeat('0', 1 - $point) . $digits;
        $point = 1;
    } elseif ($point > strlen($digits)) {
        $digits = str_pad($digits, $point, '0');
    }

    $whole = ltrim(substr($digits, 0, $point), '0');
    $fraction = substr($digits, $point);

    $result = new \BcMath\Number($whole === '' ? '0' : $whole);
    if ($fraction !== '' && $fraction[0] >= '5') {
        $result = $result->add(1);
    }

    return $m[1] === '-' ? $result->mul(-1) : $result;
}
