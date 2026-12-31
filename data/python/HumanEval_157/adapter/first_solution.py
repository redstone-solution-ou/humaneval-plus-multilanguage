import math


def right_angle_triangle(a, b, c):
    '''
    Given the lengths of the three sides of a triangle. Return True if the three
    sides form a right-angled triangle, False otherwise.
    A right-angled triangle is a triangle in which one angle is right angle or 
    90 degree.
    Example:
    right_angle_triangle(3, 4, 5) == True
    right_angle_triangle(1, 2, 3) == False
    '''
    x, y, z = sorted((a, b, c))
    if x <= 0:
        return False
    legs = x * x + y * y
    hyp = z * z
    if isinstance(legs, float) or isinstance(hyp, float):
        return math.isclose(legs, hyp, rel_tol=1e-9)
    return legs == hyp
