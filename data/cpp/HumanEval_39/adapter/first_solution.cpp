#include <cstdint>
#include <stdexcept>

namespace {

__extension__ typedef unsigned __int128 uint128;

std::uint64_t mul_mod(std::uint64_t a, std::uint64_t b, std::uint64_t m) {
    return static_cast<std::uint64_t>(static_cast<uint128>(a) * b % m);
}

std::uint64_t pow_mod(std::uint64_t base, std::uint64_t exp, std::uint64_t m) {
    std::uint64_t result = 1;
    base %= m;
    while (exp > 0) {
        if (exp & 1) {
            result = mul_mod(result, base, m);
        }
        base = mul_mod(base, base, m);
        exp >>= 1;
    }
    return result;
}

// Miller-Rabin test, deterministic for all 64-bit integers with these bases.
bool is_prime(std::uint64_t x) {
    constexpr std::uint64_t bases[] = {2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37};
    if (x < 2) {
        return false;
    }
    for (std::uint64_t p : bases) {
        if (x % p == 0) {
            return x == p;
        }
    }
    std::uint64_t d = x - 1;
    int s = 0;
    while (d % 2 == 0) {
        d /= 2;
        ++s;
    }
    for (std::uint64_t a : bases) {
        std::uint64_t y = pow_mod(a, d, x);
        if (y == 1 || y == x - 1) {
            continue;
        }
        bool composite = true;
        for (int i = 1; i < s; ++i) {
            y = mul_mod(y, y, x);
            if (y == x - 1) {
                composite = false;
                break;
            }
        }
        if (composite) {
            return false;
        }
    }
    return true;
}

}  // namespace

/// Returns the n-th number (counting from 1) that is a Fibonacci number and
/// is also prime.
///
/// Examples:
///   prime_fib(1) == 2
///   prime_fib(2) == 3
///   prime_fib(3) == 5
///   prime_fib(4) == 13
///   prime_fib(5) == 89
std::int64_t prime_fib(std::int64_t n) {
    if (n < 1 || n > 12) {
        // The 13th prime Fibonacci number does not fit in 64 bits.
        throw std::out_of_range("prime_fib: n must be between 1 and 12");
    }
    std::int64_t a = 1;
    std::int64_t b = 2;
    while (true) {
        if (is_prime(static_cast<std::uint64_t>(b)) && --n == 0) {
            return b;
        }
        const std::int64_t next = a + b;
        a = b;
        b = next;
    }
}
