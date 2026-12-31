<?php

declare(strict_types=1);

/**
 * There are eight planets in our solar system: the closest to the Sun is
 * Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn, Uranus,
 * Neptune.
 *
 * Write a function that takes two planet names as strings, $planet1 and
 * $planet2. The function should return a list of all planets whose orbits are
 * located strictly between the orbit of $planet1 and the orbit of $planet2,
 * sorted by their proximity to the Sun.
 *
 * The function should return an empty array if $planet1 or $planet2 is not a
 * correct planet name. Names are case-sensitive.
 *
 * Examples:
 *
 *     planets_between("Jupiter", "Neptune"); // ["Saturn", "Uranus"]
 *     planets_between("Earth", "Mercury");   // ["Venus"]
 *     planets_between("Mercury", "Uranus");  // ["Venus", "Earth", "Mars", "Jupiter", "Saturn"]
 *
 * @param string $planet1 the name of the first planet
 * @param string $planet2 the name of the second planet
 *
 * @return list<string> the planets between the two, from the closest to the Sun
 */
function planets_between(string $planet1, string $planet2): array
{
    $planets = ["Mercury", "Venus", "Earth", "Mars", "Jupiter", "Saturn", "Uranus", "Neptune"];

    $index1 = array_search($planet1, $planets, true);
    $index2 = array_search($planet2, $planets, true);
    if ($index1 === false || $index2 === false) {
        return [];
    }

    $start = min($index1, $index2) + 1;
    $end = max($index1, $index2);

    // The length is clamped because a negative one counts from the end of the array.
    return array_slice($planets, $start, max(0, $end - $start));
}
