#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * You're given an array of `count` deposit and withdrawal operations on a bank
 * account that starts with zero balance. Your task is to detect if at any point
 * the balance of the account falls below zero, and at that point the function
 * should return true. Otherwise it should return false.
 *
 * The array may be empty (count == 0). It must not be modified.
 *
 * Examples:
 *   below_zero((const int64_t[]){1, 2, 3}, 3)      returns false
 *   below_zero((const int64_t[]){1, 2, -4, 5}, 4)  returns true
 */
bool below_zero(const int64_t *operations, size_t count)
{
    int64_t balance = 0;

    for (size_t i = 0; i < count; i++) {
        balance += operations[i];
        if (balance < 0) {
            return true;
        }
    }
    return false;
}
