(** [fix_spaces text] is [text] with its spaces replaced as follows:
    - each run of one or two consecutive spaces has every space replaced with
      an underscore;
    - each run of more than two consecutive spaces is replaced, as a whole,
      with a single ["-"].

    [text] is encoded in UTF-8 and may hold non-ASCII text. A character is a
    Unicode code point, not a byte or a UTF-16 unit. Only the space character
    U+0020 is a space here: every other character is kept unchanged.

    Examples:
    - [fix_spaces "Example" = "Example"]
    - [fix_spaces "Example 1" = "Example_1"]
    - [fix_spaces " Example 2" = "_Example_2"]
    - [fix_spaces " Example   3" = "_Example-3"] *)
let fix_spaces (text : string) : string =
  let buf = Buffer.create (String.length text) in
  (* Writes the replacement of a run of [n] spaces. *)
  let flush n =
    if n > 2 then Buffer.add_char buf '-'
    else Buffer.add_string buf (String.make n '_')
  in
  (* In UTF-8, the byte 0x20 only ever encodes U+0020, so a scan of the bytes
     is safe. *)
  let run =
    String.fold_left
      (fun run c ->
        if c = ' ' then run + 1
        else begin
          flush run;
          Buffer.add_char buf c;
          0
        end)
      0 text
  in
  flush run;
  Buffer.contents buf
