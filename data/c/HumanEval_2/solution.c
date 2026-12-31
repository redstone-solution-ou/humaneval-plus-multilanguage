#include <stdlib.h>
#include <math.h>

/*
 * Given a positive floating point number, it can be decomposed into an
 * integer part (largest integer not greater than the given number) and
 * decimals (leftover part, always smaller than 1).
 *
 * Return the decimal part of the number.
 *
 * Example:
 *   truncate_number(3.5) returns 0.5
 */
double truncate_number(double number);

double truncate_number(double number)
{
    return number - floor(number);
}
