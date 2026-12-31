object Solution {

  /** Returns the MD5 hash of `text` (encoded as UTF-8) as a string of 32
    * lowercase hexadecimal digits, or `None` if `text` is empty.
    *
    * {{{
    * stringToMd5("Hello world") == Some("3e25960a79dbc69b674cd4ec67a72c62")
    * }}}
    */
  def stringToMd5(text: String): Option[String] =
    if (text.isEmpty) None
    else {
      val digest = java.security.MessageDigest
        .getInstance("MD5")
        .digest(text.getBytes(java.nio.charset.StandardCharsets.UTF_8))
      Some(digest.map(b => String.format("%02x", Integer.valueOf(b & 0xff))).mkString)
    }
}
