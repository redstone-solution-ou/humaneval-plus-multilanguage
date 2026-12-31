def largest_divisor(n: int) -> int:
    """ For a given number n, find the largest number that divides n evenly, smaller than n
    >>> largest_divisor(15)
    5
    """
    if n <= 1:
        raise ValueError("n must be an integer greater than 1")
    if n % 2 == 0:
        return n // 2
    factor = 3
    while factor * factor <= n:
        if n % factor == 0:
            return n // factor
        factor += 2
    return 1
