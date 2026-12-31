#include <math.h>
#include <stdio.h>
#include <stdlib.h>

/* Round to 2 decimal places, based on the exact decimal value of x. */
static double round_to_cents(double x)
{
    char buf[400]; /* large enough for any double printed with "%.2f" */

    snprintf(buf, sizeof buf, "%.2f", x);
    return strtod(buf, NULL);
}

/*
 * Given the lengths of the three sides of a triangle, return the area of the
 * triangle rounded to 2 decimal places if the three sides form a valid
 * triangle. Otherwise return -1.
 *
 * Three sides make a valid triangle when the sum of any two sides is greater
 * than the third side.
 *
 * The area is rounded to the nearest multiple of 0.01, in the same way as
 * printf("%.2f") rounds it.
 *
 * Examples:
 *   triangle_area(3, 4, 5)  returns 6.00
 *   triangle_area(1, 2, 10) returns -1
 */
double triangle_area(double a, double b, double c)
{
    if (a + b <= c || a + c <= b || b + c <= a) {
        return -1.0;
    }

    /* Heron's formula */
    double s = (a + b + c) / 2.0;
    double area = sqrt(s * (s - a) * (s - b) * (s - c));

    return round_to_cents(area);
}
