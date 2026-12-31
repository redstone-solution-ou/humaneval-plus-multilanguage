let show = function
  | None -> "None"
  | Some s -> Printf.sprintf "Some %S" s

let check c n m (expected : string option) =
  let result = rounded_avg n m in
  if result <> expected then begin
    Printf.eprintf "case %d: rounded_avg %d %d returned %s, expected %s\n"
      c n m (show result) (show expected);
    exit 1
  end
