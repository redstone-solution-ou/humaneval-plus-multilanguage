<?php

declare(strict_types=1);

/**
 * Returns the derivative of a polynomial.
 *
 * $xs holds the coefficients of the polynomial
 * $xs[0] + $xs[1] * x + $xs[2] * x^2 + ...
 * The derivative is returned in the same form. The product of an integer
 * coefficient and its exponent stays an integer.
 *
 * Examples:
 *
 *     derivative([3, 1, 2, 4, 5]); // [1, 4, 12, 20]
 *     derivative([1, 2, 3]);       // [2, 6]
 *
 * @param list<int|float> $xs
 * @return list<int|float>
 */
function derivative(array $xs): array
{
    $result = [];
    foreach (array_slice($xs, 1) as $i => $coefficient) {
        $result[] = ($i + 1) * $coefficient;
    }

    return $result;
}
