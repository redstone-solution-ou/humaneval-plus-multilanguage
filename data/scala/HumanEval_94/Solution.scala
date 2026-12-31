object Solution {

  /** Finds the largest prime number in a list of integers and returns the sum of its decimal digits.
    *
    * The list contains at least one prime number.
    *
    * {{{
    * largestPrimeDigitSum(List(0, 3, 2, 1, 3, 5, 7, 4, 5, 5, 5, 2, 181, 32, 4, 32, 3, 2, 32, 324, 4, 3)) // 10
    * largestPrimeDigitSum(List(1, 0, 1, 8, 2, 4597, 2, 1, 3, 40, 1, 2, 1, 2, 4, 2, 5, 1)) // 25
    * largestPrimeDigitSum(List(1, 3, 1, 32, 5107, 34, 83278, 109, 163, 23, 2323, 32, 30, 1, 9, 3)) // 13
    * largestPrimeDigitSum(List(0, 724, 32, 71, 99, 32, 6, 0, 5, 91, 83, 0, 5, 6)) // 11
    * largestPrimeDigitSum(List(0, 81, 12, 3, 1, 21)) // 3
    * largestPrimeDigitSum(List(0, 8, 1, 2, 1, 7)) // 7
    * }}}
    *
    * @param numbers the integers to search
    * @return the sum of the digits of the largest prime in `numbers`
    */
  def largestPrimeDigitSum(numbers: List[Long]): Long =
    numbers.distinct
      .sorted(Ordering[Long].reverse)
      .find(isPrime)
      .map(prime => prime.toString.map(_.asDigit.toLong).sum)
      .getOrElse(0L)

  private def isPrime(n: Long): Boolean =
    if (n < 2) false
    else if (n < 4) true
    else if (n % 2 == 0) false
    else {
      var divisor = 3L
      while (divisor <= n / divisor && n % divisor != 0) divisor += 2
      divisor > n / divisor
    }
}
