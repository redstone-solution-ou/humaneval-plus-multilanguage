/**
 * Returns `true` if the given number [n] is prime, and `false` otherwise.
 *
 * Examples:
 * ```
 * isPrime(6) == false
 * isPrime(101) == true
 * isPrime(11) == true
 * isPrime(13441) == true
 * isPrime(61) == true
 * isPrime(4) == false
 * isPrime(1) == false
 * ```
 */
fun isPrime(n: Long): Boolean {
    if (n < 2L) return false
    if (n < 4L) return true
    if (n % 2L == 0L || n % 3L == 0L) return false
    var divisor = 5L
    while (divisor <= n / divisor) {
        if (n % divisor == 0L || n % (divisor + 2L) == 0L) return false
        divisor += 6L
    }
    return true
}
