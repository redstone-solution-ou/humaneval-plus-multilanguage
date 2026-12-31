/**
 * Returns `true` if the length of [string] is a prime number, and `false` otherwise.
 *
 * Examples:
 * ```
 * primeLength("Hello") == true
 * primeLength("abcdcba") == true
 * primeLength("kittens") == true
 * primeLength("orange") == false
 * ```
 */
fun primeLength(string: String): Boolean {
    // Count code points, so that a character outside the BMP counts as one.
    return isPrime(string.codePointCount(0, string.length))
}

private fun isPrime(n: Int): Boolean {
    if (n < 2) return false
    var divisor = 2
    while (divisor.toLong() * divisor <= n) {
        if (n % divisor == 0) return false
        divisor++
    }
    return true
}
