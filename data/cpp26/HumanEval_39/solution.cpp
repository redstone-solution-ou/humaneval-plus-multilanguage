#include <array>
#include <cstdint>
#include <stdexcept>
#include <utility>

namespace {

std::uint64_t mul_mod(std::uint64_t a, std::uint64_t b, std::uint64_t m) {
    return static_cast<std::uint64_t>(static_cast<unsigned __int128>(a) * b % m);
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
bool is_prime(std::uint64_t n) {
    constexpr std::array<std::uint64_t, 12> bases{2,  3,  5,  7,  11, 13,
                                                  17, 19, 23, 29, 31, 37};
    if (n < 2) {
        return false;
    }
    for (const auto p : bases) {
        if (n % p == 0) {
            return n == p;
        }
    }
    std::uint64_t d = n - 1;
    int s = 0;
    while (d % 2 == 0) {
        d /= 2;
        ++s;
    }
    for (const auto a : bases) {
        std::uint64_t x = pow_mod(a, d, n);
        if (x == 1 || x == n - 1) {
            continue;
        }
        bool composite = true;
        for (int i = 1; i < s; ++i) {
            x = mul_mod(x, x, n);
            if (x == n - 1) {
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

/// Returns the n-th number (counting from 1) that is both a Fibonacci number
/// and a prime number.
///
/// Precondition: n >= 1, and the result fits in std::int64_t.
///
/// Examples:
///   prime_fib(1) == 2
///   prime_fib(2) == 3
///   prime_fib(3) == 5
///   prime_fib(4) == 13
///   prime_fib(5) == 89
std::int64_t prime_fib(std::int64_t n) {
    if (n < 1) {
        throw std::invalid_argument("n must be at least 1");
    }
    constexpr auto max_value = static_cast<std::uint64_t>(INT64_MAX);
    std::uint64_t a = 1;
    std::uint64_t b = 2;
    while (a <= max_value) {
        if (is_prime(a) && --n == 0) {
            return static_cast<std::int64_t>(a);
        }
        a = std::exchange(b, a + b);
    }
    throw std::overflow_error("the result does not fit in std::int64_t");
}
