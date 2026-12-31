let show_pairs (pairs : (string * int) list) : string =
  let show_pair (k, v) = Printf.sprintf "(\"%s\", %d)" k v in
  "[" ^ String.concat "; " (List.map show_pair pairs) ^ "]"

let check (c : int) (s : string) (expected : (string * int) list) : unit =
  let result = List.sort compare (histogram s) in
  let expected = List.sort compare expected in
  if result <> expected then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c (show_pairs result)
      (show_pairs expected);
    exit 1
  end
