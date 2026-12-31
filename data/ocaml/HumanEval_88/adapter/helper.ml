let show_array a =
  "[|"
  ^ String.concat "; " (List.map (Printf.sprintf "%LdL") (Array.to_list a))
  ^ "|]"

let check c (array : int64 array) (expected : int64 array) =
  let result = Solution.sort_array array in
  if result <> expected then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c (show_array result)
      (show_array expected);
    exit 1
  end
