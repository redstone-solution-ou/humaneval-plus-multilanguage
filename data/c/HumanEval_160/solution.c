#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

/* Non-negative big integer: little-endian 32-bit limbs, no leading zeros. */
typedef struct {
    uint32_t *limbs;
    size_t len; /* 0 for the value zero */
} big_t;

static big_t big_new(size_t len)
{
    big_t r = { calloc(len + 1, sizeof(uint32_t)), len };
    if (r.limbs == NULL) {
        abort();
    }
    return r;
}

static void big_trim(big_t *a)
{
    while (a->len > 0 && a->limbs[a->len - 1] == 0) {
        a->len--;
    }
}

static big_t big_from_u64(uint64_t value)
{
    big_t r = big_new(2);
    r.limbs[0] = (uint32_t)value;
    r.limbs[1] = (uint32_t)(value >> 32);
    big_trim(&r);
    return r;
}

static uint64_t big_low64(const big_t *a)
{
    uint64_t value = 0;
    if (a->len > 0) {
        value |= a->limbs[0];
    }
    if (a->len > 1) {
        value |= (uint64_t)a->limbs[1] << 32;
    }
    return value;
}

static int big_cmp(const big_t *a, const big_t *b)
{
    if (a->len != b->len) {
        return a->len < b->len ? -1 : 1;
    }
    for (size_t i = a->len; i-- > 0;) {
        if (a->limbs[i] != b->limbs[i]) {
            return a->limbs[i] < b->limbs[i] ? -1 : 1;
        }
    }
    return 0;
}

static big_t big_mul(const big_t *a, const big_t *b)
{
    big_t r = big_new(a->len + b->len);
    for (size_t i = 0; i < a->len; i++) {
        uint64_t carry = 0;
        for (size_t j = 0; j < b->len; j++) {
            uint64_t t = (uint64_t)a->limbs[i] * b->limbs[j] + r.limbs[i + j] + carry;
            r.limbs[i + j] = (uint32_t)t;
            carry = t >> 32;
        }
        r.limbs[i + b->len] = (uint32_t)carry;
    }
    big_trim(&r);
    return r;
}

/* Floor of a / b, by binary long division. b is not zero. */
static big_t big_div(const big_t *a, const big_t *b)
{
    if (b->len == 0) {
        abort();
    }
    if (big_cmp(a, b) < 0) {
        return big_new(0);
    }
    big_t q = big_new(a->len);
    big_t r = big_new(b->len + 1);
    r.len = 0;
    for (size_t i = a->len * 32; i-- > 0;) {
        /* r = 2 * r + next bit of a */
        uint32_t carry = (a->limbs[i / 32] >> (i % 32)) & 1u;
        for (size_t j = 0; j < r.len; j++) {
            uint32_t next = r.limbs[j] >> 31;
            r.limbs[j] = (r.limbs[j] << 1) | carry;
            carry = next;
        }
        if (carry != 0) {
            r.limbs[r.len++] = carry;
        }
        if (big_cmp(&r, b) >= 0) {
            uint64_t borrow = 0;
            for (size_t j = 0; j < r.len; j++) {
                uint64_t sub = (j < b->len ? b->limbs[j] : 0) + borrow;
                uint64_t cur = r.limbs[j];
                borrow = cur < sub;
                r.limbs[j] = (uint32_t)(cur - sub);
            }
            big_trim(&r);
            q.limbs[i / 32] |= (uint32_t)1 << (i % 32);
        }
    }
    free(r.limbs);
    big_trim(&q);
    return q;
}

static big_t big_pow(uint64_t base, const big_t *exponent)
{
    if (exponent->len == 0) {
        return big_from_u64(1);
    }
    if (base <= 1) {
        return big_from_u64(base);
    }
    big_t b = big_from_u64(base);
    big_t r = big_from_u64(1);
    for (size_t i = exponent->len * 32; i-- > 0;) {
        big_t t = big_mul(&r, &r);
        free(r.limbs);
        r = t;
        if ((exponent->limbs[i / 32] >> (i % 32)) & 1u) {
            t = big_mul(&r, &b);
            free(r.limbs);
            r = t;
        }
    }
    free(b.limbs);
    return r;
}

/* The parsers start at operand *pos and leave *pos at the last operand used. */
static big_t parse_power(const char *const *operators, const int64_t *operands,
                         size_t count, size_t *pos)
{
    uint64_t base = (uint64_t)operands[*pos];
    if (*pos + 1 < count && strcmp(operators[*pos], "**") == 0) {
        ++*pos;
        big_t exponent = parse_power(operators, operands, count, pos);
        big_t r = big_pow(base, &exponent);
        free(exponent.limbs);
        return r;
    }
    return big_from_u64(base);
}

static big_t parse_term(const char *const *operators, const int64_t *operands,
                        size_t count, size_t *pos)
{
    big_t acc = parse_power(operators, operands, count, pos);
    while (*pos + 1 < count) {
        bool is_mul = strcmp(operators[*pos], "*") == 0;
        bool is_div = strcmp(operators[*pos], "//") == 0;
        if (!is_mul && !is_div) {
            break;
        }
        ++*pos;
        big_t rhs = parse_power(operators, operands, count, pos);
        big_t r = is_mul ? big_mul(&acc, &rhs) : big_div(&acc, &rhs);
        free(acc.limbs);
        free(rhs.limbs);
        acc = r;
    }
    return acc;
}

/*
 * Build an algebraic expression from an array of operators and an array of
 * integers, and return the value of this expression.
 *
 * The expression is
 *     operands[0] operators[0] operands[1] operators[1] operands[2] ...
 *
 * The basic algebra operations are these strings:
 *     "+"   addition
 *     "-"   subtraction
 *     "*"   multiplication
 *     "//"  floor division
 *     "**"  exponentiation
 *
 * The usual precedence applies: "**" binds tightest, then "*" and "//", then
 * "+" and "-". Operators of equal precedence group from left to right, except
 * "**", which groups from right to left (2 ** 3 ** 2 is 2 ** 9). 0 ** 0 is 1.
 *
 * Example:
 *     const char *operators[] = {"+", "*", "-"};
 *     int64_t operands[] = {2, 3, 4, 5};
 *     do_algebra(operators, operands, 4) returns 9   (2 + 3 * 4 - 5)
 *
 * Notes:
 *     operand_count is the length of operands, and it is at least 2.
 *     The length of operators is operand_count - 1.
 *     The operands are non-negative, and the expression never divides by zero.
 *     The final result fits in an int64_t, but intermediate values may be
 *     too large for any built-in integer type.
 */
int64_t do_algebra(const char *const *operators, const int64_t *operands, size_t operand_count)
{
    /* The final result fits in 64 bits, so the sum of the terms can be
     * computed modulo 2^64. */
    uint64_t total = 0;
    bool negative = false;
    size_t pos = 0;
    while (pos < operand_count) {
        big_t term = parse_term(operators, operands, operand_count, &pos);
        uint64_t low = big_low64(&term);
        free(term.limbs);
        total = negative ? total - low : total + low;
        if (pos + 1 < operand_count) {
            negative = strcmp(operators[pos], "-") == 0;
        }
        pos++;
    }
    return (int64_t)total;
}
