#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

namespace {

// Unsigned big integer: little-endian 32-bit limbs without leading zeros.
// Zero is the empty vector.
using Big = std::vector<std::uint32_t>;

void big_trim(Big& a) {
    while (!a.empty() && a.back() == 0) a.pop_back();
}

Big big_from(std::uint64_t value) {
    Big r;
    while (value != 0) {
        r.push_back(static_cast<std::uint32_t>(value));
        value >>= 32;
    }
    return r;
}

bool big_less(const Big& a, const Big& b) {
    if (a.size() != b.size()) return a.size() < b.size();
    for (std::size_t i = a.size(); i-- > 0;) {
        if (a[i] != b[i]) return a[i] < b[i];
    }
    return false;
}

void big_add(Big& a, const Big& b) {
    if (a.size() < b.size()) a.resize(b.size(), 0);
    std::uint64_t carry = 0;
    for (std::size_t i = 0; i < a.size(); ++i) {
        carry += a[i];
        if (i < b.size()) carry += b[i];
        a[i] = static_cast<std::uint32_t>(carry);
        carry >>= 32;
    }
    if (carry != 0) a.push_back(static_cast<std::uint32_t>(carry));
}

// Requires a >= b.
void big_sub(Big& a, const Big& b) {
    std::uint64_t borrow = 0;
    for (std::size_t i = 0; i < a.size(); ++i) {
        const std::uint64_t rhs = (i < b.size() ? b[i] : 0u) + borrow;
        const std::uint64_t lhs = a[i];
        borrow = lhs < rhs ? 1 : 0;
        a[i] = static_cast<std::uint32_t>(lhs - rhs);
    }
    big_trim(a);
}

Big big_mul(const Big& a, const Big& b) {
    if (a.empty() || b.empty()) return {};
    Big r(a.size() + b.size(), 0);
    for (std::size_t i = 0; i < a.size(); ++i) {
        std::uint64_t carry = 0;
        for (std::size_t j = 0; j < b.size(); ++j) {
            carry += static_cast<std::uint64_t>(a[i]) * b[j] + r[i + j];
            r[i + j] = static_cast<std::uint32_t>(carry);
            carry >>= 32;
        }
        r[i + b.size()] = static_cast<std::uint32_t>(carry);
    }
    big_trim(r);
    return r;
}

Big big_div(const Big& a, const Big& b) {
    if (b.empty()) throw std::domain_error("division by zero");
    if (big_less(a, b)) return {};
    // The top b.size() - 1 limbs of a are always less than b.
    const std::size_t low = a.size() - (b.size() - 1);
    Big rem(a.begin() + static_cast<std::ptrdiff_t>(low), a.end());
    Big quotient(low, 0);
    for (std::size_t i = low; i-- > 0;) {
        for (int bit = 31; bit >= 0; --bit) {
            std::uint32_t carry = (a[i] >> bit) & 1u;
            for (std::uint32_t& limb : rem) {
                const std::uint32_t next = limb >> 31;
                limb = (limb << 1) | carry;
                carry = next;
            }
            if (carry != 0) rem.push_back(carry);
            if (!big_less(rem, b)) {
                big_sub(rem, b);
                quotient[i] |= std::uint32_t{1} << bit;
            }
        }
    }
    big_trim(quotient);
    return quotient;
}

Big big_pow(const Big& base, const Big& exponent) {
    const Big one = big_from(1);
    if (exponent.empty() || base == one) return one;
    if (base.empty()) return {};
    Big r = one;
    for (std::size_t i = exponent.size(); i-- > 0;) {
        for (int bit = 31; bit >= 0; --bit) {
            r = big_mul(r, r);
            if ((exponent[i] >> bit) & 1u) r = big_mul(r, base);
        }
    }
    return r;
}

std::uint64_t big_to_u64(const Big& a) {
    if (a.size() > 2) throw std::overflow_error("result does not fit in 64 bits");
    std::uint64_t r = 0;
    for (std::size_t i = a.size(); i-- > 0;) r = (r << 32) | a[i];
    return r;
}

}  // namespace

/// Builds an algebraic expression from a list of operators and a list of
/// operands, and returns the value of this expression.
///
/// The expression is
///     operands[0] operators[0] operands[1] operators[1] operands[2] ...
///
/// The basic algebra operations are:
///   - "+"  : addition
///   - "-"  : subtraction
///   - "*"  : multiplication
///   - "//" : floor division
///   - "**" : exponentiation
///
/// The usual precedence rules apply: "**" binds tightest and is
/// right-associative, then come "*" and "//" (left-associative), then
/// "+" and "-" (left-associative).
///
/// Example:
///     operators = {"+", "*", "-"}
///     operands = {2, 3, 4, 5}
///     result = 2 + 3 * 4 - 5
///     do_algebra(operators, operands) returns 9
///
/// Notes:
///   - The length of operators is equal to the length of operands minus one.
///   - operands holds non-negative integers.
///   - operators has at least one element, and operands has at least two.
///   - The expression never divides by zero.
///   - The final result fits in a std::int64_t, but intermediate values
///     (for example a large power that is then divided) may not fit.
std::int64_t do_algebra(const std::vector<std::string>& operators,
                        const std::vector<std::int64_t>& operands) {
    const std::size_t count = operators.size();
    std::size_t pos = 0;  // index of the current operand

    auto operand_at = [&](std::size_t i) {
        return big_from(static_cast<std::uint64_t>(operands[i]));
    };

    // A chain of "**", evaluated from right to left.
    auto parse_power = [&]() {
        std::size_t last = pos;
        while (last < count && operators[last] == "**") ++last;
        Big value = operand_at(last);
        for (std::size_t k = last; k > pos; --k) {
            value = big_pow(operand_at(k - 1), value);
        }
        pos = last;
        return value;
    };

    // A chain of "*" and "//", evaluated from left to right.
    auto parse_term = [&]() {
        Big value = parse_power();
        while (pos < count && (operators[pos] == "*" || operators[pos] == "//")) {
            const bool multiply = operators[pos] == "*";
            ++pos;
            const Big rhs = parse_power();
            value = multiply ? big_mul(value, rhs) : big_div(value, rhs);
        }
        return value;
    };

    // All terms are non-negative: sum the added and the subtracted ones apart.
    Big added;
    Big subtracted;
    bool negative = false;
    while (true) {
        const Big term = parse_term();
        big_add(negative ? subtracted : added, term);
        if (pos >= count) break;
        negative = operators[pos] == "-";
        ++pos;
    }

    if (big_less(added, subtracted)) {
        big_sub(subtracted, added);
        return static_cast<std::int64_t>(std::uint64_t{0} - big_to_u64(subtracted));
    }
    big_sub(added, subtracted);
    return static_cast<std::int64_t>(big_to_u64(added));
}
