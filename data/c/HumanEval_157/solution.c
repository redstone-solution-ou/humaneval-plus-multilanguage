#include <stdbool.h>

/*
 * Given the lengths of the three sides of a triangle, return true if the
 * three sides form a right-angled triangle, false otherwise.
 *
 * A right-angled triangle is a triangle in which one angle is a right angle,
 * that is, 90 degrees. The sides may be given in any order, and the lengths
 * are compared exactly, without a tolerance.
 *
 * Examples:
 *   right_angle_triangle(3, 4, 5) == true
 *   right_angle_triangle(1, 2, 3) == false
 */
bool right_angle_triangle(double a, double b, double c)
{
    double a2 = a * a;
    double b2 = b * b;
    double c2 = c * c;

    return a2 == b2 + c2 || b2 == a2 + c2 || c2 == a2 + b2;
}
