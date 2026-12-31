def check(c: Int, decimal: BigInt, expected: String): Unit = {
  val result = decimalToBinary(decimal)
  if (result != expected)
    throw new AssertionError(s"case $c: decimalToBinary($decimal) returned \"$result\", expected \"$expected\"")
}
