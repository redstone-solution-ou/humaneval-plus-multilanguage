object Solution {

  /** Returns `true` if the length of the given string is a prime number, and `false` otherwise.
    *
    * The length is the number of Unicode characters (code points) in the string.
    *
    * Examples:
    * {{{
    * primeLength("Hello") == true
    * primeLength("abcdcba") == true
    * primeLength("kittens") == true
    * primeLength("orange") == false
    * }}}
    */
  def primeLength(string: String): Boolean =
    isPrime(string.codePointCount(0, string.length))

  private def isPrime(n: Int): Boolean =
    n >= 2 && Iterator.from(2).takeWhile(d => d * d <= n).forall(d => n % d != 0)
}
