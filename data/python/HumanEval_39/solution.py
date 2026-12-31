def prime_fib(n: int):
    """
    prime_fib returns n-th number that is a Fibonacci number and it's also prime.
    >>> prime_fib(1)
    2
    >>> prime_fib(2)
    3
    >>> prime_fib(3)
    5
    >>> prime_fib(4)
    13
    >>> prime_fib(5)
    89
    """
    if n < 1:
        raise ValueError("n must be a positive integer")

    small_primes = (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41)

    def is_prime(m: int) -> bool:
        if m < 2:
            return False
        for p in small_primes:
            if m % p == 0:
                return m == p

        # Miller-Rabin: write m - 1 as d * 2**s with d odd
        d, s = m - 1, 0
        while d % 2 == 0:
            d //= 2
            s += 1

        for a in small_primes:
            x = pow(a, d, m)
            if x == 1 or x == m - 1:
                continue
            for _ in range(s - 1):
                x = x * x % m
                if x == m - 1:
                    break
            else:
                return False
        return True

    a, b = 1, 2
    count = 0
    while True:
        if is_prime(b):
            count += 1
            if count == n:
                return b
        a, b = b, a + b
