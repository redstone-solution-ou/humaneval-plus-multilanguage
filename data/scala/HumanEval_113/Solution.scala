object Solution {

  /** Given a list of strings, where each string consists of only digits, returns a list.
    * Each element `i` of the output should be "the number of odd elements in the
    * string i of the input." where all the i's should be replaced by the number
    * of odd digits in the i'th string of the input.
    *
    * {{{
    * >>> oddCount(List("1234567"))
    * List("the number of odd elements 4n the str4ng 4 of the 4nput.")
    * >>> oddCount(List("3", "11111111"))
    * List("the number of odd elements 1n the str1ng 1 of the 1nput.",
    *      "the number of odd elements 8n the str8ng 8 of the 8nput.")
    * }}}
    */
  def oddCount(lst: List[String]): List[String] =
    lst.map { s =>
      val n = s.count(c => c.asDigit % 2 == 1)
      s"the number of odd elements ${n}n the str${n}ng ${n} of the ${n}nput."
    }
}
