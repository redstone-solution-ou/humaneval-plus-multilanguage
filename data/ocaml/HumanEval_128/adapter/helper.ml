let show_result = function
  | None -> "None"
  | Some n -> Printf.sprintf "Some (%d)" n

let check c (arr : int list) (expected : int option) =
  let result = prod_signs arr in
  if result <> expected then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_result result) (show_result expected);
    exit 1
  end
