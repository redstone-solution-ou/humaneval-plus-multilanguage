<?php

declare(strict_types=1);

/**
 * Returns the number of mangoes in a basket of fruit.
 *
 * The basket contains only apples, oranges and mangoes. The string $s gives
 * the number of apples and the number of oranges in the basket, and $n is the
 * total number of fruits in the basket.
 *
 * Examples:
 *
 *     fruit_distribution("5 apples and 6 oranges", 19);    // 19 - 5 - 6 = 8
 *     fruit_distribution("0 apples and 1 oranges", 3);     // 3 - 0 - 1 = 2
 *     fruit_distribution("2 apples and 3 oranges", 100);   // 100 - 2 - 3 = 95
 *     fruit_distribution("100 apples and 1 oranges", 120); // 120 - 100 - 1 = 19
 *
 * @param string $s the description of the apples and the oranges
 * @param int    $n the total number of fruits in the basket
 *
 * @return int the number of mangoes in the basket
 */
function fruit_distribution(string $s, int $n): int
{
    preg_match_all('/[0-9]+/', $s, $matches);

    return $n - array_sum(array_map(intval(...), $matches[0]));
}
