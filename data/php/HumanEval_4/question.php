<?php

declare(strict_types=1);

/**
 * Calculates the Mean Absolute Deviation of a list of numbers around the mean
 * of this data set.
 *
 * Mean Absolute Deviation is the average absolute difference between each
 * element and a centerpoint (the mean in this case):
 * MAD = average | x - x_mean |
 *
 * Example:
 *
 *     mean_absolute_deviation([1.0, 2.0, 3.0, 4.0]); // 1.0
 *
 * @param list<float> $numbers
 * @return float
 */
function mean_absolute_deviation(array $numbers): float
{
    throw new \LogicException("not implemented");
}
