def closest_integer(value):
    '''
    Create a function that takes a value (string) representing a number
    and returns the closest integer to it. If the number is equidistant
    from two integers, round it away from zero.

    Examples
    >>> closest_integer("10")
    10
    >>> closest_integer("15.3")
    15

    Note:
    Rounding away from zero means that if the given number is equidistant
    from two integers, the one you should return is the one that is the
    farthest from zero. For example closest_integer("14.5") should
    return 15 and closest_integer("-14.5") should return -15.
    '''
    from fractions import Fraction
    from math import floor

    # Exact arithmetic: a float loses the low digits of a large number.
    val = Fraction(value.strip())
    magnitude = floor(abs(val) + Fraction(1, 2))
    return magnitude if val >= 0 else -magnitude
