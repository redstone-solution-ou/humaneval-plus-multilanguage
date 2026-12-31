#include <inttypes.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

#define LIMB_BASE 1000000000u
#define LIMB_DIGITS 9

/* A non-negative big integer: base 10^9 limbs, least significant first. */
struct big {
    uint32_t *limbs;
    size_t len;
    size_t cap;
};

/* Multiplies b by factor (at most UINT32_MAX). Returns 0, or -1 if out of memory. */
static int big_mul(struct big *b, uint64_t factor)
{
    uint64_t carry = 0;

    for (size_t i = 0; i < b->len; i++) {
        uint64_t cur = b->limbs[i] * factor + carry;
        b->limbs[i] = (uint32_t)(cur % LIMB_BASE);
        carry = cur / LIMB_BASE;
    }
    while (carry > 0) {
        if (b->len == b->cap) {
            size_t cap = b->cap * 2;
            uint32_t *limbs = realloc(b->limbs, cap * sizeof *limbs);
            if (limbs == NULL)
                return -1;
            b->limbs = limbs;
            b->cap = cap;
        }
        b->limbs[b->len++] = (uint32_t)(carry % LIMB_BASE);
        carry /= LIMB_BASE;
    }
    return 0;
}

/* Returns the decimal digits of b in a malloc'd string, or NULL. */
static char *big_to_string(const struct big *b)
{
    size_t size = b->len * LIMB_DIGITS + 2;
    char *s = malloc(size);
    if (s == NULL)
        return NULL;

    size_t pos = (size_t)snprintf(s, size, "%" PRIu32, b->limbs[b->len - 1]);
    for (size_t i = b->len - 1; i-- > 0;)
        pos += (size_t)snprintf(s + pos, size - pos, "%09" PRIu32, b->limbs[i]);
    return s;
}

/*
 * The Brazilian factorial is defined as:
 *   brazilian_factorial(n) = n! * (n-1)! * (n-2)! * ... * 1!
 * where n > 0
 *
 * For example:
 *   special_factorial(4) returns "288"
 *
 * The function receives an integer as input and returns the special
 * factorial of this integer.
 *
 * The result can be far larger than any built-in integer type, so it is
 * returned as a null-terminated string of decimal digits, without leading
 * zeros. The string is allocated with malloc, and the caller must free it.
 */
char *special_factorial(int64_t n)
{
    struct big b = {malloc(16 * sizeof(uint32_t)), 1, 16};
    if (b.limbs == NULL)
        return NULL;
    b.limbs[0] = 1;

    /* The factor k appears in k!, (k+1)!, ..., n!: n - k + 1 times.
     * Small factors are grouped while their product fits in 32 bits. */
    uint64_t factor = 1;
    for (int64_t k = 2; k <= n; k++) {
        for (int64_t i = k; i <= n; i++) {
            if (factor > UINT32_MAX / (uint64_t)k) {
                if (big_mul(&b, factor) != 0) {
                    free(b.limbs);
                    return NULL;
                }
                factor = 1;
            }
            factor *= (uint64_t)k;
        }
    }

    char *result = NULL;
    if (big_mul(&b, factor) == 0)
        result = big_to_string(&b);
    free(b.limbs);
    return result;
}
