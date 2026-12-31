open Solution

let check c n expected =
  let result = starts_one_ends n in
  if result <> expected then begin
    Printf.eprintf "case %d: got %d, expected %d\n" c result expected;
    exit 1
  end

let chunk_0000 () =
  check 0 1 1;
  print_endline "ok 0 HEP_OK_TOKEN";
  check 1 2 18;
  print_endline "ok 1 HEP_OK_TOKEN";
  check 2 3 180;
  print_endline "ok 2 HEP_OK_TOKEN";
  check 3 4 1800;
  print_endline "ok 3 HEP_OK_TOKEN";
  check 4 5 18000;
  print_endline "ok 4 HEP_OK_TOKEN";
  check 5 6 180000;
  print_endline "ok 5 HEP_OK_TOKEN";
  check 6 10 1800000000;
  print_endline "ok 6 HEP_OK_TOKEN";
  check 7 12 180000000000;
  print_endline "ok 7 HEP_OK_TOKEN";
  check 8 15 180000000000000;
  print_endline "ok 8 HEP_OK_TOKEN";
  check 11 8 18000000;
  print_endline "ok 11 HEP_OK_TOKEN";
  check 16 14 18000000000000;
  print_endline "ok 16 HEP_OK_TOKEN";
  check 18 19 1800000000000000000;
  print_endline "ok 18 HEP_OK_TOKEN";
  check 19 13 1800000000000;
  print_endline "ok 19 HEP_OK_TOKEN";
  check 20 9 180000000;
  print_endline "ok 20 HEP_OK_TOKEN";
  check 25 7 1800000;
  print_endline "ok 25 HEP_OK_TOKEN";
  check 28 16 1800000000000000;
  print_endline "ok 28 HEP_OK_TOKEN";
  check 30 17 18000000000000000;
  print_endline "ok 30 HEP_OK_TOKEN";
  check 33 11 18000000000;
  print_endline "ok 33 HEP_OK_TOKEN";
  ()

let () =
  chunk_0000 ();
  print_endline "OK"
