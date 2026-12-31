object Solution {

  /** Calculates the Mean Absolute Deviation of the given numbers around the
    * mean of this dataset.
    *
    * Mean Absolute Deviation is the average absolute difference between each
    * element and a centerpoint (the mean in this case):
    *
    * MAD = average | x - x_mean |
    *
    * {{{
    * meanAbsoluteDeviation(List(1.0, 2.0, 3.0, 4.0)) // 1.0
    * }}}
    */
  def meanAbsoluteDeviation(numbers: List[Double]): Double = {
    val mean = numbers.sum / numbers.length
    numbers.map(x => math.abs(x - mean)).sum / numbers.length
  }
}
