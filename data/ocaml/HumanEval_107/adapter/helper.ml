let check (c : int) (n : int) (expected : int * int) : unit =
  let result = even_odd_palindrome n in
  if result <> expected then begin
    let show (a, b) = Printf.sprintf "(%d, %d)" a b in
    Printf.eprintf "case %d: got %s, expected %s\n" c (show result)
      (show expected);
    exit 1
  end
