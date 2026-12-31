<?php

declare(strict_types=1);

/**
 * You're a hungry rabbit, and you have already eaten a certain number of carrots,
 * but now you need to eat more carrots to complete the day's meals.
 * Return an array of [total number of carrots eaten after your meals,
 *                     number of carrots left after your meals].
 * If there are not enough remaining carrots, you will eat all the remaining carrots,
 * but will still be hungry.
 *
 * Examples:
 *
 *     eat(5, 6, 10);  // [11, 4]
 *     eat(4, 8, 9);   // [12, 1]
 *     eat(1, 10, 10); // [11, 0]
 *     eat(2, 11, 5);  // [7, 0]
 *
 * Constraints:
 *  - 0 <= $number <= 1000
 *  - 0 <= $need <= 1000
 *  - 0 <= $remaining <= 1000
 *
 * Have fun :)
 *
 * @param int $number    the number of carrots that you have eaten
 * @param int $need      the number of carrots that you need to eat
 * @param int $remaining the number of remaining carrots that exist in stock
 *
 * @return array{int, int} the total number of carrots eaten, and the number of carrots left
 */
function eat(int $number, int $need, int $remaining): array
{
    $eaten = min($need, $remaining);

    return [$number + $eaten, $remaining - $eaten];
}
