def check(c: Int, operators: List[String], operands: List[Long], expected: BigInt): Unit = {
  val result = doAlgebra(operators, operands)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
