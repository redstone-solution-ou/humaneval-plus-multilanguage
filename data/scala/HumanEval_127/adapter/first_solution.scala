object Solution {

  private def isPrime(n: Long): Boolean =
    if (n < 2L) false
    else if (n < 4L) true
    else if (n % 2L == 0L) false
    else {
      var d = 3L
      while (d <= n / d && n % d != 0L) d += 2L
      d > n / d
    }

  /** You are given two intervals, where each interval is a pair of integers.
    * For example, interval = (start, end) = (1L, 2L).
    *
    * The given intervals are closed, which means that the interval (start, end)
    * includes both start and end. For each given interval, it is assumed that
    * its start is less than or equal to its end.
    *
    * Your task is to determine whether the length of the intersection of these
    * two intervals is a prime number.
    *
    * For example, the intersection of the intervals (1L, 3L) and (2L, 4L) is
    * (2L, 3L), whose length is 1, which is not a prime number.
    *
    * If the length of the intersection is a prime number, return "YES",
    * otherwise return "NO". If the two intervals don't intersect, return "NO".
    *
    * Examples:
    * {{{
    * intersection((1L, 2L), (2L, 3L))    // "NO"
    * intersection((-1L, 1L), (0L, 4L))   // "NO"
    * intersection((-3L, -1L), (-5L, 5L)) // "YES"
    * }}}
    */
  def intersection(interval1: (Long, Long), interval2: (Long, Long)): String = {
    val start = math.max(interval1._1, interval2._1)
    val end = math.min(interval1._2, interval2._2)
    if (isPrime(end - start)) "YES" else "NO"
  }
}
