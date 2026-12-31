<?php

declare(strict_types=1);

/**
 * The Brazilian factorial is defined as:
 * brazilian_factorial(n) = n! * (n-1)! * (n-2)! * ... * 1!
 * where n > 0
 *
 * For example:
 *
 *     echo special_factorial(4); // 288
 *
 * The function receives an integer as input and returns the special
 * factorial of this integer. The result can be far larger than PHP_INT_MAX,
 * so it is returned as an arbitrary-precision integer.
 *
 * @param int $n a positive integer
 * @return \BcMath\Number the special factorial of $n, with a scale of 0
 */
function special_factorial(int $n): \BcMath\Number
{
    $factorial = new \BcMath\Number(1);
    $result = new \BcMath\Number(1);

    for ($i = 2; $i <= $n; $i++) {
        $factorial = $factorial->mul($i);
        $result = $result->mul($factorial);
    }

    return $result;
}
