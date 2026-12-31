open Solution

let check c (n : int) (expected : int) =
  let result = fibfib n in
  if not (Int.equal result expected) then begin
    Printf.eprintf "case %d: got %d, expected %d\n" c result expected;
    exit 1
  end

let chunk_0000 () =
  check 0 2 1;
  print_endline "ok 0 HEP_OK_TOKEN";
  check 1 1 0;
  print_endline "ok 1 HEP_OK_TOKEN";
  check 2 5 4;
  print_endline "ok 2 HEP_OK_TOKEN";
  check 3 8 24;
  print_endline "ok 3 HEP_OK_TOKEN";
  check 4 10 81;
  print_endline "ok 4 HEP_OK_TOKEN";
  check 5 12 274;
  print_endline "ok 5 HEP_OK_TOKEN";
  check 6 14 927;
  print_endline "ok 6 HEP_OK_TOKEN";
  check 7 20 35890;
  print_endline "ok 7 HEP_OK_TOKEN";
  check 8 0 0;
  print_endline "ok 8 HEP_OK_TOKEN";
  check 9 15 1705;
  print_endline "ok 9 HEP_OK_TOKEN";
  check 10 23 223317;
  print_endline "ok 10 HEP_OK_TOKEN";
  check 11 21 66012;
  print_endline "ok 11 HEP_OK_TOKEN";
  check 12 25 755476;
  print_endline "ok 12 HEP_OK_TOKEN";
  check 13 13 504;
  print_endline "ok 13 HEP_OK_TOKEN";
  check 14 19 19513;
  print_endline "ok 14 HEP_OK_TOKEN";
  check 15 57 222332455004452;
  print_endline "ok 15 HEP_OK_TOKEN";
  check 16 22 121415;
  print_endline "ok 16 HEP_OK_TOKEN";
  check 17 24 410744;
  print_endline "ok 17 HEP_OK_TOKEN";
  check 18 56 120879712950776;
  print_endline "ok 18 HEP_OK_TOKEN";
  check 19 18 10609;
  print_endline "ok 19 HEP_OK_TOKEN";
  check 20 0 0;
  print_endline "ok 20 HEP_OK_TOKEN";
  check 21 1 0;
  print_endline "ok 21 HEP_OK_TOKEN";
  check 22 58 408933139743937;
  print_endline "ok 22 HEP_OK_TOKEN";
  check 23 11 149;
  print_endline "ok 23 HEP_OK_TOKEN";
  check 24 26 1389537;
  print_endline "ok 24 HEP_OK_TOKEN";
  check 25 60 1383410902447554;
  print_endline "ok 25 HEP_OK_TOKEN";
  check 26 4 2;
  print_endline "ok 26 HEP_OK_TOKEN";
  check 27 59 752145307699165;
  print_endline "ok 27 HEP_OK_TOKEN";
  check 28 16 3136;
  print_endline "ok 28 HEP_OK_TOKEN";
  check 29 27 2555757;
  print_endline "ok 29 HEP_OK_TOKEN";
  check 30 28 4700770;
  print_endline "ok 30 HEP_OK_TOKEN";
  check 31 3 1;
  print_endline "ok 31 HEP_OK_TOKEN";
  check 32 17 5768;
  print_endline "ok 32 HEP_OK_TOKEN";
  check 33 61 2544489349890656;
  print_endline "ok 33 HEP_OK_TOKEN";
  check 34 62 4680045560037375;
  print_endline "ok 34 HEP_OK_TOKEN";
  check 35 29 8646064;
  print_endline "ok 35 HEP_OK_TOKEN";
  check 36 30 15902591;
  print_endline "ok 36 HEP_OK_TOKEN";
  check 37 31 29249425;
  print_endline "ok 37 HEP_OK_TOKEN";
  check 38 32 53798080;
  print_endline "ok 38 HEP_OK_TOKEN";
  check 39 48 922906855808;
  print_endline "ok 39 HEP_OK_TOKEN";
  check 40 47 501774317241;
  print_endline "ok 40 HEP_OK_TOKEN";
  check 41 46 272809183135;
  print_endline "ok 41 HEP_OK_TOKEN";
  check 42 55 65720971788709;
  print_endline "ok 42 HEP_OK_TOKEN";
  check 43 49 1697490356184;
  print_endline "ok 43 HEP_OK_TOKEN";
  check 44 50 3122171529233;
  print_endline "ok 44 HEP_OK_TOKEN";
  check 45 51 5742568741225;
  print_endline "ok 45 HEP_OK_TOKEN";
  check 46 52 10562230626642;
  print_endline "ok 46 HEP_OK_TOKEN";
  check 47 53 19426970897100;
  print_endline "ok 47 HEP_OK_TOKEN";
  check 48 54 35731770264967;
  print_endline "ok 48 HEP_OK_TOKEN";
  check 49 33 98950096;
  print_endline "ok 49 HEP_OK_TOKEN";
  ()

let chunk_0001 () =
  check 50 73 3814116544533214284;
  print_endline "ok 50 HEP_OK_TOKEN";
  check 51 34 181997601;
  print_endline "ok 51 HEP_OK_TOKEN";
  check 52 63 8607945812375585;
  print_endline "ok 52 HEP_OK_TOKEN";
  check 53 45 148323355432;
  print_endline "ok 53 HEP_OK_TOKEN";
  check 54 72 2073693258389777176;
  print_endline "ok 54 HEP_OK_TOKEN";
  check 58 71 1127444240280152749;
  print_endline "ok 58 HEP_OK_TOKEN";
  check 59 43 43844049029;
  print_endline "ok 59 HEP_OK_TOKEN";
  check 60 9 44;
  print_endline "ok 60 HEP_OK_TOKEN";
  check 61 35 334745777;
  print_endline "ok 61 HEP_OK_TOKEN";
  check 62 44 80641778674;
  print_endline "ok 62 HEP_OK_TOKEN";
  ()

let () =
  chunk_0000 ();
  chunk_0001 ();
  print_endline "OK"
