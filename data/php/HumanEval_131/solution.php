<?php

declare(strict_types=1);

/**
 * Given a positive integer $n, return the product of its odd digits.
 * Return 0 if all digits are even.
 *
 * Both $n and the result can exceed the range of int, so they are
 * BcMath\Number objects that hold integers (scale 0).
 *
 * For example:
 *
 *     digits(new \BcMath\Number(1));   // new \BcMath\Number(1)
 *     digits(new \BcMath\Number(4));   // new \BcMath\Number(0)
 *     digits(new \BcMath\Number(235)); // new \BcMath\Number(15)
 */
function digits(\BcMath\Number $n): \BcMath\Number
{
    $product = new \BcMath\Number(1);
    $hasOdd = false;

    foreach (str_split((string) $n) as $char) {
        $digit = (int) $char;
        if ($digit % 2 === 1) {
            $product = $product->mul($digit);
            $hasOdd = true;
        }
    }

    return $hasOdd ? $product : new \BcMath\Number(0);
}
