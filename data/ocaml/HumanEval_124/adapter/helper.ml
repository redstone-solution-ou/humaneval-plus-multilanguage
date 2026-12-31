let check c (date : string) (expected : bool) =
  let result = valid_date date in
  if result <> expected then begin
    Printf.eprintf "case %d: valid_date %S returned %b, expected %b\n" c date
      result expected;
    exit 1
  end
