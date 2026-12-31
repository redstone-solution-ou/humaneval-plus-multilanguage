open Solution

let show_int_list l =
  "[" ^ String.concat "; " (List.map string_of_int l) ^ "]"

let check c (n : int) (expected : int list) =
  let result = f n in
  if not (List.equal Int.equal result expected) then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_int_list result) (show_int_list expected);
    exit 1
  end

let chunk_0000 () =
  check 0 5 [1; 2; 6; 24; 15];
  print_endline "ok 0 HEP_OK_TOKEN";
  check 1 7 [1; 2; 6; 24; 15; 720; 28];
  print_endline "ok 1 HEP_OK_TOKEN";
  check 2 1 [1];
  print_endline "ok 2 HEP_OK_TOKEN";
  check 3 3 [1; 2; 6];
  print_endline "ok 3 HEP_OK_TOKEN";
  check 4 0 [];
  print_endline "ok 4 HEP_OK_TOKEN";
  check 5 2 [1; 2];
  print_endline "ok 5 HEP_OK_TOKEN";
  check 6 4 [1; 2; 6; 24];
  print_endline "ok 6 HEP_OK_TOKEN";
  check 7 6 [1; 2; 6; 24; 15; 720];
  print_endline "ok 7 HEP_OK_TOKEN";
  check 8 8 [1; 2; 6; 24; 15; 720; 28; 40320];
  print_endline "ok 8 HEP_OK_TOKEN";
  check 9 10 [1; 2; 6; 24; 15; 720; 28; 40320; 45; 3628800];
  print_endline "ok 9 HEP_OK_TOKEN";
  check 11 15 [1; 2; 6; 24; 15; 720; 28; 40320; 45; 3628800; 66; 479001600; 91; 87178291200; 120];
  print_endline "ok 11 HEP_OK_TOKEN";
  check 12 20 [1; 2; 6; 24; 15; 720; 28; 40320; 45; 3628800; 66; 479001600; 91; 87178291200; 120; 20922789888000; 153; 6402373705728000; 190; 2432902008176640000];
  print_endline "ok 12 HEP_OK_TOKEN";
  check 13 12 [1; 2; 6; 24; 15; 720; 28; 40320; 45; 3628800; 66; 479001600];
  print_endline "ok 13 HEP_OK_TOKEN";
  check 14 11 [1; 2; 6; 24; 15; 720; 28; 40320; 45; 3628800; 66];
  print_endline "ok 14 HEP_OK_TOKEN";
  check 15 9 [1; 2; 6; 24; 15; 720; 28; 40320; 45];
  print_endline "ok 15 HEP_OK_TOKEN";
  check 16 19 [1; 2; 6; 24; 15; 720; 28; 40320; 45; 3628800; 66; 479001600; 91; 87178291200; 120; 20922789888000; 153; 6402373705728000; 190];
  print_endline "ok 16 HEP_OK_TOKEN";
  check 21 13 [1; 2; 6; 24; 15; 720; 28; 40320; 45; 3628800; 66; 479001600; 91];
  print_endline "ok 21 HEP_OK_TOKEN";
  check 22 18 [1; 2; 6; 24; 15; 720; 28; 40320; 45; 3628800; 66; 479001600; 91; 87178291200; 120; 20922789888000; 153; 6402373705728000];
  print_endline "ok 22 HEP_OK_TOKEN";
  check 23 21 [1; 2; 6; 24; 15; 720; 28; 40320; 45; 3628800; 66; 479001600; 91; 87178291200; 120; 20922789888000; 153; 6402373705728000; 190; 2432902008176640000; 231];
  print_endline "ok 23 HEP_OK_TOKEN";
  check 28 16 [1; 2; 6; 24; 15; 720; 28; 40320; 45; 3628800; 66; 479001600; 91; 87178291200; 120; 20922789888000];
  print_endline "ok 28 HEP_OK_TOKEN";
  check 32 17 [1; 2; 6; 24; 15; 720; 28; 40320; 45; 3628800; 66; 479001600; 91; 87178291200; 120; 20922789888000; 153];
  print_endline "ok 32 HEP_OK_TOKEN";
  check 33 14 [1; 2; 6; 24; 15; 720; 28; 40320; 45; 3628800; 66; 479001600; 91; 87178291200];
  print_endline "ok 33 HEP_OK_TOKEN";
  ()

let () =
  chunk_0000 ();
  print_endline "OK"
