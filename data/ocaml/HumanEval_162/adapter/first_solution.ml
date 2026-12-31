(** [string_to_md5 text] is [Some h], where [h] is the MD5 hash of the bytes of
    [text], written as 32 lowercase hexadecimal digits.
    It is [None] if [text] is the empty string.

    Example:
    - [string_to_md5 "Hello world" = Some "3e25960a79dbc69b674cd4ec67a72c62"]
    - [string_to_md5 "" = None] *)
let string_to_md5 (text : string) : string option =
  if text = "" then None
  else Some (Digest.to_hex (Digest.string text))
