open Solution

let check c n expected =
  let result = fib4 n in
  if result <> expected then begin
    Printf.eprintf "case %d: got %d, expected %d\n" c result expected;
    exit 1
  end

let chunk_0000 () =
  check 0 5 4;
  print_endline "ok 0 HEP_OK_TOKEN";
  check 1 8 28;
  print_endline "ok 1 HEP_OK_TOKEN";
  check 2 10 104;
  print_endline "ok 2 HEP_OK_TOKEN";
  check 3 12 386;
  print_endline "ok 3 HEP_OK_TOKEN";
  check 4 1 0;
  print_endline "ok 4 HEP_OK_TOKEN";
  check 5 2 2;
  print_endline "ok 5 HEP_OK_TOKEN";
  check 6 3 0;
  print_endline "ok 6 HEP_OK_TOKEN";
  check 7 4 2;
  print_endline "ok 7 HEP_OK_TOKEN";
  check 8 6 8;
  print_endline "ok 8 HEP_OK_TOKEN";
  check 9 7 14;
  print_endline "ok 9 HEP_OK_TOKEN";
  check 10 9 54;
  print_endline "ok 10 HEP_OK_TOKEN";
  check 11 11 200;
  print_endline "ok 11 HEP_OK_TOKEN";
  check 12 15 2764;
  print_endline "ok 12 HEP_OK_TOKEN";
  check 13 20 73552;
  print_endline "ok 13 HEP_OK_TOKEN";
  check 14 19 38158;
  print_endline "ok 14 HEP_OK_TOKEN";
  check 15 21 141776;
  print_endline "ok 15 HEP_OK_TOKEN";
  check 16 16 5328;
  print_endline "ok 16 HEP_OK_TOKEN";
  check 17 17 10270;
  print_endline "ok 17 HEP_OK_TOKEN";
  check 18 14 1434;
  print_endline "ok 18 HEP_OK_TOKEN";
  check 19 18 19796;
  print_endline "ok 19 HEP_OK_TOKEN";
  check 20 22 273282;
  print_endline "ok 20 HEP_OK_TOKEN";
  check 21 0 0;
  print_endline "ok 21 HEP_OK_TOKEN";
  check 22 13 744;
  print_endline "ok 22 HEP_OK_TOKEN";
  check 23 23 526768;
  print_endline "ok 23 HEP_OK_TOKEN";
  check 24 24 1015378;
  print_endline "ok 24 HEP_OK_TOKEN";
  check 25 41 71083647136;
  print_endline "ok 25 HEP_OK_TOKEN";
  check 26 25 1957204;
  print_endline "ok 26 HEP_OK_TOKEN";
  check 28 26 3772632;
  print_endline "ok 28 HEP_OK_TOKEN";
  check 29 27 7271982;
  print_endline "ok 29 HEP_OK_TOKEN";
  check 33 40 36877489824;
  print_endline "ok 33 HEP_OK_TOKEN";
  check 37 39 19131675294;
  print_endline "ok 37 HEP_OK_TOKEN";
  check 39 28 14017196;
  print_endline "ok 39 HEP_OK_TOKEN";
  check 40 29 27019014;
  print_endline "ok 40 HEP_OK_TOKEN";
  check 44 30 52080824;
  print_endline "ok 44 HEP_OK_TOKEN";
  check 47 31 100389016;
  print_endline "ok 47 HEP_OK_TOKEN";
  check 48 32 193506050;
  print_endline "ok 48 HEP_OK_TOKEN";
  check 49 33 372994904;
  print_endline "ok 49 HEP_OK_TOKEN";
  check 50 34 718970794;
  print_endline "ok 50 HEP_OK_TOKEN";
  check 51 42 137018135298;
  print_endline "ok 51 HEP_OK_TOKEN";
  check 52 43 264110947552;
  print_endline "ok 52 HEP_OK_TOKEN";
  check 57 38 9925323044;
  print_endline "ok 57 HEP_OK_TOKEN";
  check 62 37 5149158974;
  print_endline "ok 62 HEP_OK_TOKEN";
  check 63 44 509090219810;
  print_endline "ok 63 HEP_OK_TOKEN";
  check 64 35 1385860764;
  print_endline "ok 64 HEP_OK_TOKEN";
  check 65 45 981302949796;
  print_endline "ok 65 HEP_OK_TOKEN";
  check 68 36 2671332512;
  print_endline "ok 68 HEP_OK_TOKEN";
  check 74 50 26112283777288;
  print_endline "ok 74 HEP_OK_TOKEN";
  check 75 46 1891522252456;
  print_endline "ok 75 HEP_OK_TOKEN";
  check 76 49 13546793363542;
  print_endline "ok 76 HEP_OK_TOKEN";
  check 77 51 50333045302120;
  print_endline "ok 77 HEP_OK_TOKEN";
  ()

let chunk_0001 () =
  check 78 47 3646026369614;
  print_endline "ok 78 HEP_OK_TOKEN";
  check 81 52 97020064234626;
  print_endline "ok 81 HEP_OK_TOKEN";
  check 82 48 7027941791676;
  print_endline "ok 82 HEP_OK_TOKEN";
  check 83 53 187012186677576;
  print_endline "ok 83 HEP_OK_TOKEN";
  check 86 54 360477579991610;
  print_endline "ok 86 HEP_OK_TOKEN";
  check 93 68 3523669487722032972;
  print_endline "ok 93 HEP_OK_TOKEN";
  check 94 67 1828044717908083822;
  print_endline "ok 94 HEP_OK_TOKEN";
  check 97 55 694842876205932;
  print_endline "ok 97 HEP_OK_TOKEN";
  check 113 61 35639919326849136;
  print_endline "ok 113 HEP_OK_TOKEN";
  check 114 62 68698153303713410;
  print_endline "ok 114 HEP_OK_TOKEN";
  check 115 63 132419948094134672;
  print_endline "ok 115 HEP_OK_TOKEN";
  check 116 64 255247656741676658;
  print_endline "ok 116 HEP_OK_TOKEN";
  check 122 66 948371435605898616;
  print_endline "ok 122 HEP_OK_TOKEN";
  check 123 65 492005677466373876;
  print_endline "ok 123 HEP_OK_TOKEN";
  ()

let () =
  chunk_0000 ();
  chunk_0001 ();
  print_endline "OK"
