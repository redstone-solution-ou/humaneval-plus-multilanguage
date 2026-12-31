import Solution.*

object Test {
  def check(c: Int, n: Long, expected: Long): Unit = {
    val result: Long = primeFib(n)
    if (result != expected)
      throw new AssertionError(s"case $c: got $result, expected $expected")
  }

  object Chunk0000 {
    def run(): Unit = {
      check(0, 1L, 2L)
      println("ok 0 HEP_OK_TOKEN")
      check(1, 2L, 3L)
      println("ok 1 HEP_OK_TOKEN")
      check(2, 3L, 5L)
      println("ok 2 HEP_OK_TOKEN")
      check(3, 4L, 13L)
      println("ok 3 HEP_OK_TOKEN")
      check(4, 5L, 89L)
      println("ok 4 HEP_OK_TOKEN")
      check(5, 6L, 233L)
      println("ok 5 HEP_OK_TOKEN")
      check(6, 7L, 1597L)
      println("ok 6 HEP_OK_TOKEN")
      check(7, 8L, 28657L)
      println("ok 7 HEP_OK_TOKEN")
      check(8, 9L, 514229L)
      println("ok 8 HEP_OK_TOKEN")
      check(9, 10L, 433494437L)
      println("ok 9 HEP_OK_TOKEN")
      check(10, 11L, 2971215073L)
      println("ok 10 HEP_OK_TOKEN")
      check(11, 12L, 99194853094755497L)
      println("ok 11 HEP_OK_TOKEN")
    }
  }

  def main(args: Array[String]): Unit = {
    Chunk0000.run()
    println("OK")
  }
}
