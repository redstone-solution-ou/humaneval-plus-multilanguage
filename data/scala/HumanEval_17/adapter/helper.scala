def check(c: Int, musicString: String, expected: List[Long]): Unit = {
  val result = parseMusic(musicString)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
