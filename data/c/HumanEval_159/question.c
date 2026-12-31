#include <stdint.h>

/* The outcome of a rabbit's meals. */
typedef struct {
    int64_t total_eaten; /* total number of carrots eaten after the meals */
    int64_t left;        /* number of carrots left after the meals */
} eat_result_t;

eat_result_t eat(int64_t number, int64_t need, int64_t remaining);

/*
 * You're a hungry rabbit, and you have already eaten a certain number of
 * carrots, but now you need to eat more carrots to complete the day's meals.
 *
 * Return a structure that holds the total number of carrots eaten after your
 * meals (total_eaten) and the number of carrots left after your meals (left).
 * If there are not enough remaining carrots, you will eat all the remaining
 * carrots, but will still be hungry.
 *
 * Parameters:
 *   number:    the number of carrots that you have already eaten.
 *   need:      the number of carrots that you need to eat.
 *   remaining: the number of carrots that remain in stock.
 *
 * Constraints:
 *   0 <= number <= 1000
 *   0 <= need <= 1000
 *   0 <= remaining <= 1000
 *
 * Examples:
 *   eat(5, 6, 10)  returns {11, 4}
 *   eat(4, 8, 9)   returns {12, 1}
 *   eat(1, 10, 10) returns {11, 0}
 *   eat(2, 11, 5)  returns {7, 0}
 *
 * Have fun :)
 */
eat_result_t eat(int64_t number, int64_t need, int64_t remaining)
{
    (void)number;
    (void)need;
    (void)remaining;
    /* TODO: write the solution. */
    return (eat_result_t){-1, -1};
}
