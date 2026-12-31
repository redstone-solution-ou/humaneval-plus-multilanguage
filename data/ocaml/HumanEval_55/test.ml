open Solution

let check c n expected =
  let result = fib n in
  if result <> expected then begin
    Printf.eprintf "case %d: got %d, expected %d\n" c result expected;
    exit 1
  end

let chunk_0000 () =
  check 0 10 55;
  print_endline "ok 0 HEP_OK_TOKEN";
  check 1 1 1;
  print_endline "ok 1 HEP_OK_TOKEN";
  check 2 8 21;
  print_endline "ok 2 HEP_OK_TOKEN";
  check 3 11 89;
  print_endline "ok 3 HEP_OK_TOKEN";
  check 4 12 144;
  print_endline "ok 4 HEP_OK_TOKEN";
  check 5 0 0;
  print_endline "ok 5 HEP_OK_TOKEN";
  check 6 0 0;
  print_endline "ok 6 HEP_OK_TOKEN";
  check 7 1 1;
  print_endline "ok 7 HEP_OK_TOKEN";
  check 8 16 987;
  print_endline "ok 8 HEP_OK_TOKEN";
  check 9 2 1;
  print_endline "ok 9 HEP_OK_TOKEN";
  check 10 17 1597;
  print_endline "ok 10 HEP_OK_TOKEN";
  check 11 15 610;
  print_endline "ok 11 HEP_OK_TOKEN";
  check 12 14 377;
  print_endline "ok 12 HEP_OK_TOKEN";
  check 13 63 6557470319842;
  print_endline "ok 13 HEP_OK_TOKEN";
  check 14 64 10610209857723;
  print_endline "ok 14 HEP_OK_TOKEN";
  check 15 13 233;
  print_endline "ok 15 HEP_OK_TOKEN";
  check 16 3 2;
  print_endline "ok 16 HEP_OK_TOKEN";
  check 17 71 308061521170129;
  print_endline "ok 17 HEP_OK_TOKEN";
  check 18 72 498454011879264;
  print_endline "ok 18 HEP_OK_TOKEN";
  check 19 70 190392490709135;
  print_endline "ok 19 HEP_OK_TOKEN";
  check 20 35 9227465;
  print_endline "ok 20 HEP_OK_TOKEN";
  check 21 62 4052739537881;
  print_endline "ok 21 HEP_OK_TOKEN";
  check 22 69 117669030460994;
  print_endline "ok 22 HEP_OK_TOKEN";
  check 23 36 14930352;
  print_endline "ok 23 HEP_OK_TOKEN";
  check 24 34 5702887;
  print_endline "ok 24 HEP_OK_TOKEN";
  check 25 61 2504730781961;
  print_endline "ok 25 HEP_OK_TOKEN";
  check 26 67 44945570212853;
  print_endline "ok 26 HEP_OK_TOKEN";
  check 27 4 3;
  print_endline "ok 27 HEP_OK_TOKEN";
  check 28 5 5;
  print_endline "ok 28 HEP_OK_TOKEN";
  check 29 66 27777890035288;
  print_endline "ok 29 HEP_OK_TOKEN";
  check 30 65 17167680177565;
  print_endline "ok 30 HEP_OK_TOKEN";
  check 31 74 1304969544928657;
  print_endline "ok 31 HEP_OK_TOKEN";
  check 32 73 806515533049393;
  print_endline "ok 32 HEP_OK_TOKEN";
  check 33 75 2111485077978050;
  print_endline "ok 33 HEP_OK_TOKEN";
  check 34 44 701408733;
  print_endline "ok 34 HEP_OK_TOKEN";
  check 35 28 317811;
  print_endline "ok 35 HEP_OK_TOKEN";
  check 36 18 2584;
  print_endline "ok 36 HEP_OK_TOKEN";
  check 37 6 8;
  print_endline "ok 37 HEP_OK_TOKEN";
  check 38 45 1134903170;
  print_endline "ok 38 HEP_OK_TOKEN";
  check 39 68 72723460248141;
  print_endline "ok 39 HEP_OK_TOKEN";
  check 40 29 514229;
  print_endline "ok 40 HEP_OK_TOKEN";
  check 41 7 13;
  print_endline "ok 41 HEP_OK_TOKEN";
  check 42 27 196418;
  print_endline "ok 42 HEP_OK_TOKEN";
  check 43 86 420196140727489673;
  print_endline "ok 43 HEP_OK_TOKEN";
  check 44 60 1548008755920;
  print_endline "ok 44 HEP_OK_TOKEN";
  ()

let () =
  chunk_0000 ();
  print_endline "OK"
