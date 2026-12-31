(** [string_sequence n] is a string containing the space-delimited integers
    from [0] up to [n] inclusive.

    {[
      string_sequence 0 = "0"
      string_sequence 5 = "0 1 2 3 4 5"
    ]} *)
let string_sequence (n : int) : string =
  let buf = Buffer.create 1024 in
  for i = 0 to n do
    if i > 0 then Buffer.add_char buf ' ';
    Buffer.add_string buf (string_of_int i)
  done;
  Buffer.contents buf
