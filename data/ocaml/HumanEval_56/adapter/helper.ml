let check c brackets expected =
  let result = correct_bracketing brackets in
  if result <> expected then begin
    Printf.eprintf "case %d: correct_bracketing %S returned %b, expected %b\n"
      c brackets result expected;
    exit 1
  end
