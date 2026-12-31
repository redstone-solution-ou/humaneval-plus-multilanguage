#include <algorithm>
#include <cstddef>
#include <cstdint>
#include <ranges>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

namespace {

// Arbitrary-precision natural number: little-endian 32-bit limbs without
// leading zero limbs. Zero is the empty vector.
using Natural = std::vector<std::uint32_t>;

void trim(Natural& n) {
    while (!n.empty() && n.back() == 0) {
        n.pop_back();
    }
}

Natural make_natural(std::uint64_t value) {
    Natural n{static_cast<std::uint32_t>(value), static_cast<std::uint32_t>(value >> 32)};
    trim(n);
    return n;
}

// The low 64 bits of n.
std::uint64_t low_bits(const Natural& n) {
    std::uint64_t value = 0;
    if (n.size() > 0) {
        value |= n[0];
    }
    if (n.size() > 1) {
        value |= static_cast<std::uint64_t>(n[1]) << 32;
    }
    return value;
}

bool less_than(const Natural& a, const Natural& b) {
    if (a.size() != b.size()) {
        return a.size() < b.size();
    }
    return std::ranges::lexicographical_compare(a | std::views::reverse,
                                                b | std::views::reverse);
}

Natural add(const Natural& a, const Natural& b) {
    Natural sum;
    std::uint64_t carry = 0;
    for (std::size_t i = 0; i < std::max(a.size(), b.size()); ++i) {
        carry += i < a.size() ? a[i] : 0u;
        carry += i < b.size() ? b[i] : 0u;
        sum.push_back(static_cast<std::uint32_t>(carry));
        carry >>= 32;
    }
    if (carry != 0) {
        sum.push_back(static_cast<std::uint32_t>(carry));
    }
    return sum;
}

// Requires a >= b.
Natural subtract(Natural a, const Natural& b) {
    std::uint64_t borrow = 0;
    for (std::size_t i = 0; i < a.size(); ++i) {
        const std::uint64_t take = borrow + (i < b.size() ? b[i] : 0u);
        borrow = a[i] < take ? 1 : 0;
        a[i] = static_cast<std::uint32_t>(a[i] - take);
    }
    trim(a);
    return a;
}

Natural multiply(const Natural& a, const Natural& b) {
    Natural product(a.size() + b.size(), 0);
    for (std::size_t i = 0; i < a.size(); ++i) {
        std::uint64_t carry = 0;
        for (std::size_t j = 0; j < b.size(); ++j) {
            carry += static_cast<std::uint64_t>(a[i]) * b[j] + product[i + j];
            product[i + j] = static_cast<std::uint32_t>(carry);
            carry >>= 32;
        }
        product[i + b.size()] = static_cast<std::uint32_t>(carry);
    }
    trim(product);
    return product;
}

Natural divide(const Natural& a, const Natural& b) {
    if (b.empty()) {
        throw std::domain_error("division by zero");
    }
    if (less_than(a, b)) {
        return {};
    }
    // The top limbs of a that are fewer than those of b form the first remainder.
    const std::size_t rest = a.size() - b.size() + 1;
    Natural remainder(a.begin() + static_cast<std::ptrdiff_t>(rest), a.end());
    Natural quotient(rest, 0);
    for (std::size_t i = rest; i-- > 0;) {
        for (int bit = 31; bit >= 0; --bit) {
            std::uint32_t carry = (a[i] >> bit) & 1u;
            for (std::uint32_t& limb : remainder) {
                const std::uint32_t next = limb >> 31;
                limb = (limb << 1) | carry;
                carry = next;
            }
            if (carry != 0) {
                remainder.push_back(carry);
            }
            if (!less_than(remainder, b)) {
                remainder = subtract(std::move(remainder), b);
                quotient[i] |= std::uint32_t{1} << bit;
            }
        }
    }
    trim(quotient);
    return quotient;
}

Natural power(Natural base, const Natural& exponent) {
    const Natural one = make_natural(1);
    if (exponent.empty()) {
        return one;
    }
    if (base.empty() || base == one) {
        return base;
    }
    if (exponent.size() > 2) {
        throw std::overflow_error("exponent too large");
    }
    Natural result = one;
    std::uint64_t e = low_bits(exponent);
    while (true) {
        if (e & 1) {
            result = multiply(result, base);
        }
        e >>= 1;
        if (e == 0) {
            return result;
        }
        base = multiply(base, base);
    }
}

// Recursive-descent evaluator. Operator i stands between operands i and i + 1.
struct Evaluator {
    const std::vector<std::string>& operators;
    const std::vector<std::int64_t>& operands;
    std::size_t pos = 0;

    bool next_is(const std::string& op) const {
        return pos < operators.size() && operators[pos] == op;
    }

    // operand [ "**" factor ]
    Natural factor() {
        Natural base = make_natural(static_cast<std::uint64_t>(operands.at(pos)));
        if (!next_is("**")) {
            return base;
        }
        ++pos;
        const Natural exponent = factor();
        return power(std::move(base), exponent);
    }

    // factor { ("*" | "//") factor }
    Natural term() {
        Natural value = factor();
        while (next_is("*") || next_is("//")) {
            const bool is_product = operators[pos] == "*";
            ++pos;
            const Natural rhs = factor();
            value = is_product ? multiply(value, rhs) : divide(value, rhs);
        }
        return value;
    }

    // term { ("+" | "-") term }
    std::int64_t expression() {
        // Every term is non-negative, so sum the two signs separately.
        Natural positive = term();
        Natural negative;
        while (pos < operators.size()) {
            const bool is_sum = next_is("+");
            if (!is_sum && !next_is("-")) {
                throw std::invalid_argument("unknown operator");
            }
            ++pos;
            Natural& total = is_sum ? positive : negative;
            total = add(total, term());
        }
        if (less_than(positive, negative)) {
            const std::uint64_t magnitude = low_bits(subtract(negative, positive));
            return static_cast<std::int64_t>(std::uint64_t{0} - magnitude);
        }
        return static_cast<std::int64_t>(low_bits(subtract(positive, negative)));
    }
};

}  // namespace

/// Given two vectors, `operators` and `operands`, where the first one holds
/// basic algebra operations and the second one holds integers, build the
/// algebraic expression and return its value.
///
/// The basic algebra operations:
///   Addition       ( "+" )
///   Subtraction    ( "-" )
///   Multiplication ( "*" )
///   Floor division ( "//" )
///   Exponentiation ( "**" )
///
/// The usual precedence applies: "**" binds tightest and is right-associative,
/// then "*" and "//", then "+" and "-", which are all left-associative.
///
/// Example:
///   operators = {"+", "*", "-"}
///   operands  = {2, 3, 4, 5}
///   result    = 2 + 3 * 4 - 5
///   => do_algebra(operators, operands) == 9
///
/// Notes:
///   - The size of `operators` is equal to the size of `operands` minus one.
///   - `operands` holds non-negative integers.
///   - `operators` has at least one element, and `operands` has at least two.
///   - The final result fits in std::int64_t, but intermediate values may not.
std::int64_t do_algebra(const std::vector<std::string>& operators,
                        const std::vector<std::int64_t>& operands) {
    Evaluator evaluator{operators, operands};
    return evaluator.expression();
}
