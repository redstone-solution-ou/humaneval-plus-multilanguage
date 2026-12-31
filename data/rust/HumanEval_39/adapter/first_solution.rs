/// Returns the `n`-th number (counting from 1) that is both a Fibonacci number
/// and prime.
///
/// # Examples
///
/// ```
/// assert_eq!(prime_fib(1), 2);
/// assert_eq!(prime_fib(2), 3);
/// assert_eq!(prime_fib(3), 5);
/// assert_eq!(prime_fib(4), 13);
/// assert_eq!(prime_fib(5), 89);
/// ```
pub fn prime_fib(n: i64) -> i64 {
    let (mut a, mut b) = (1i64, 2i64);
    let mut count = 0;
    loop {
        if is_prime(b as u64) {
            count += 1;
            if count == n {
                return b;
            }
        }
        (a, b) = (b, a + b);
    }
}

/// Computes `base^exp mod modulus` without overflow.
fn pow_mod(base: u64, mut exp: u64, modulus: u64) -> u64 {
    let m = modulus as u128;
    let mut base = base as u128 % m;
    let mut result = 1u128;
    while exp > 0 {
        if exp & 1 == 1 {
            result = result * base % m;
        }
        base = base * base % m;
        exp >>= 1;
    }
    result as u64
}

/// Miller-Rabin primality test, deterministic for every `u64` with these bases.
fn is_prime(n: u64) -> bool {
    const BASES: [u64; 12] = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37];
    if n < 2 {
        return false;
    }
    for p in BASES {
        if n % p == 0 {
            return n == p;
        }
    }
    let s = (n - 1).trailing_zeros();
    let d = (n - 1) >> s;
    BASES.iter().all(|&a| {
        let mut x = pow_mod(a, d, n);
        if x == 1 || x == n - 1 {
            return true;
        }
        for _ in 1..s {
            x = pow_mod(x, 2, n);
            if x == n - 1 {
                return true;
            }
        }
        false
    })
}
