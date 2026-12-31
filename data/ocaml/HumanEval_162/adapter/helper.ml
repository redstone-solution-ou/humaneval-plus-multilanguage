let show_result = function
  | None -> "None"
  | Some s -> Printf.sprintf "Some %S" s

let check c text expected =
  let result = string_to_md5 text in
  if result <> expected then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_result result) (show_result expected);
    exit 1
  end
