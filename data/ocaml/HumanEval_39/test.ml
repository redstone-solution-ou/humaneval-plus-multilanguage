open Solution

let check c n expected =
  let result = prime_fib n in
  if not (Int.equal result expected) then begin
    Printf.eprintf "case %d: prime_fib %d returned %d, expected %d\n" c n result expected;
    exit 1
  end

let chunk_0000 () =
  check 0 1 2;
  print_endline "ok 0 HEP_OK_TOKEN";
  check 1 2 3;
  print_endline "ok 1 HEP_OK_TOKEN";
  check 2 3 5;
  print_endline "ok 2 HEP_OK_TOKEN";
  check 3 4 13;
  print_endline "ok 3 HEP_OK_TOKEN";
  check 4 5 89;
  print_endline "ok 4 HEP_OK_TOKEN";
  check 5 6 233;
  print_endline "ok 5 HEP_OK_TOKEN";
  check 6 7 1597;
  print_endline "ok 6 HEP_OK_TOKEN";
  check 7 8 28657;
  print_endline "ok 7 HEP_OK_TOKEN";
  check 8 9 514229;
  print_endline "ok 8 HEP_OK_TOKEN";
  check 9 10 433494437;
  print_endline "ok 9 HEP_OK_TOKEN";
  check 10 11 2971215073;
  print_endline "ok 10 HEP_OK_TOKEN";
  check 11 12 99194853094755497;
  print_endline "ok 11 HEP_OK_TOKEN";
  ()

let () =
  chunk_0000 ();
  print_endline "OK"
