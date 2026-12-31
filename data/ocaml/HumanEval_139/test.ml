open Solution

let check c n expected =
  let result = special_factorial n in
  if not (Int.equal result expected) then begin
    Printf.eprintf "case %d: special_factorial %d returned %d, expected %d\n"
      c n result expected;
    exit 1
  end

let chunk_0000 () =
  check 0 4 288;
  print_endline "ok 0 HEP_OK_TOKEN";
  check 1 5 34560;
  print_endline "ok 1 HEP_OK_TOKEN";
  check 2 7 125411328000;
  print_endline "ok 2 HEP_OK_TOKEN";
  check 3 1 1;
  print_endline "ok 3 HEP_OK_TOKEN";
  check 4 2 2;
  print_endline "ok 4 HEP_OK_TOKEN";
  check 5 3 12;
  print_endline "ok 5 HEP_OK_TOKEN";
  check 6 6 24883200;
  print_endline "ok 6 HEP_OK_TOKEN";
  check 7 8 5056584744960000;
  print_endline "ok 7 HEP_OK_TOKEN";
  ()

let () =
  chunk_0000 ();
  print_endline "OK"
