<?php

declare(strict_types=1);

/**
 * Implement the function f that takes $n as a parameter, and returns a list
 * of size $n, such that the value of the element for i is the factorial of i
 * if i is even, or the sum of the numbers from 1 to i otherwise.
 * i starts from 1 (the first element of the list is the value for i = 1).
 * The factorial of i is the multiplication of the numbers from 1 to i
 * (1 * 2 * ... * i).
 *
 * The factorials can exceed the range of int, so every element of the list
 * is an integer of arbitrary precision, given as a string of decimal digits
 * (as the bcmath functions do).
 *
 * Example:
 * f(5) === ["1", "2", "6", "24", "15"]
 *
 * @param int $n the size of the list ($n >= 0)
 * @return list<numeric-string>
 */
function f(int $n): array
{
    $result = [];
    $factorial = "1";
    $sum = 0;
    for ($i = 1; $i <= $n; $i++) {
        $factorial = bcmul($factorial, (string) $i, 0);
        $sum += $i;
        $result[] = $i % 2 === 0 ? $factorial : (string) $sum;
    }

    return $result;
}
