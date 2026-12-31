<?php

declare(strict_types=1);

/**
 * Returns a pair with the sum and the product of all the integers in a list.
 *
 * The sum of an empty list is 0, and its product is 1.
 * The final sum and the final product always fit in an int, but the product
 * of only some of the integers may not (for example when the list contains 0).
 *
 * Examples:
 *
 *     sum_product([]);           // [0, 1]
 *     sum_product([1, 2, 3, 4]); // [10, 24]
 *
 * @param list<int> $numbers
 *
 * @return array{int, int} the sum, then the product
 */
function sum_product(array $numbers): array
{
    // A zero is handled first: the partial products could overflow to float.
    $product = in_array(0, $numbers, true) ? 0 : array_product($numbers);

    return [array_sum($numbers), $product];
}
