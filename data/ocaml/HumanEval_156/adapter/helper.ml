let check c number expected =
  let result = int_to_mini_roman number in
  if not (String.equal result expected) then begin
    Printf.eprintf "case %d: int_to_mini_roman %d returned %S, expected %S\n"
      c number result expected;
    exit 1
  end
