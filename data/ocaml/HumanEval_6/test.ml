open Solution

let show_int_list (l : int list) : string =
  "[" ^ String.concat "; " (List.map string_of_int l) ^ "]"

let check (c : int) (paren_string : string) (expected : int list) : unit =
  let result = parse_nested_parens paren_string in
  if result <> expected then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_int_list result) (show_int_list expected);
    exit 1
  end

let chunk_0000 () =
  check 0 "(()()) ((())) () ((())()())" [2; 3; 1; 3];
  print_endline "ok 0 HEP_OK_TOKEN";
  check 1 "() (()) ((())) (((())))" [1; 2; 3; 4];
  print_endline "ok 1 HEP_OK_TOKEN";
  check 2 "(()(())((())))" [4];
  print_endline "ok 2 HEP_OK_TOKEN";
  check 3 "" [];
  print_endline "ok 3 HEP_OK_TOKEN";
  check 4 "((()))" [3];
  print_endline "ok 4 HEP_OK_TOKEN";
  check 5 "(())(()())" [2];
  print_endline "ok 5 HEP_OK_TOKEN";
  check 6 "(())(()(()))((()()))" [3];
  print_endline "ok 6 HEP_OK_TOKEN";
  check 7 "(()()(((())))(()(())))()" [5];
  print_endline "ok 7 HEP_OK_TOKEN";
  check 8 "()((()))" [3];
  print_endline "ok 8 HEP_OK_TOKEN";
  check 9 "(())" [2];
  print_endline "ok 9 HEP_OK_TOKEN";
  check 10 "()()()" [1];
  print_endline "ok 10 HEP_OK_TOKEN";
  check 11 "()(())" [2];
  print_endline "ok 11 HEP_OK_TOKEN";
  check 12 "(((())(()(()))((()()))))(()(()))((()()))" [5];
  print_endline "ok 12 HEP_OK_TOKEN";
  check 13 "(()()(()(())((()()(((())))(()(())))())(((()))))(()(())))()" [8];
  print_endline "ok 13 HEP_OK_TOKEN";
  check 14 "((()(())(()(()))((()()))))" [5];
  print_endline "ok 14 HEP_OK_TOKEN";
  check 15 "(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()" [7];
  print_endline "ok 15 HEP_OK_TOKEN";
  check 16 "((()()(((())))(()(())))())((()()))" [6];
  print_endline "ok 16 HEP_OK_TOKEN";
  check 17 "(()()(((())((()()(((())))(()(())))())(((()))))(()(()))))()" [9];
  print_endline "ok 17 HEP_OK_TOKEN";
  check 18 "()(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()((()))" [7];
  print_endline "ok 18 HEP_OK_TOKEN";
  check 19 "((()(())((()(()))((()())))))" [6];
  print_endline "ok 19 HEP_OK_TOKEN";
  check 20 "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))" [11];
  print_endline "ok 20 HEP_OK_TOKEN";
  check 21 "((((((())(())))())((()()()(()(((()(()))))))))()(((())(()(()))((()()()))()))((()))()(()))()" [10];
  print_endline "ok 21 HEP_OK_TOKEN";
  check 22 "()()()()()()" [1];
  print_endline "ok 22 HEP_OK_TOKEN";
  check 23 "((((((()))(()()((()))))(()))))" [8];
  print_endline "ok 23 HEP_OK_TOKEN";
  check 24 "(((())))" [4];
  print_endline "ok 24 HEP_OK_TOKEN";
  check 25 "((()())()())" [3];
  print_endline "ok 25 HEP_OK_TOKEN";
  check 26 "()()()()()" [1];
  print_endline "ok 26 HEP_OK_TOKEN";
  check 27 "((((())()))()(()))(())" [5];
  print_endline "ok 27 HEP_OK_TOKEN";
  check 28 "((())()()()((((())(())))))" [6];
  print_endline "ok 28 HEP_OK_TOKEN";
  check 29 "(((((((()()()((()))(())()((()))((()())(())))))))()())()())" [10];
  print_endline "ok 29 HEP_OK_TOKEN";
  check 30 "((((())())))(())(())" [5];
  print_endline "ok 30 HEP_OK_TOKEN";
  check 31 "()(((())))" [4];
  print_endline "ok 31 HEP_OK_TOKEN";
  check 32 "(((((((())))))))" [8];
  print_endline "ok 32 HEP_OK_TOKEN";
  check 33 "(((((()(((()))))(()))()()())(())))()(())(())" [9];
  print_endline "ok 33 HEP_OK_TOKEN";
  check 34 "((())())()()" [3];
  print_endline "ok 34 HEP_OK_TOKEN";
  check 35 "((())()()((((())(())))))" [6];
  print_endline "ok 35 HEP_OK_TOKEN";
  check 36 "(()(())()())" [3];
  print_endline "ok 36 HEP_OK_TOKEN";
  check 37 "((((())(())))()()())((()))(())" [5];
  print_endline "ok 37 HEP_OK_TOKEN";
  check 38 "((()))()()()" [3];
  print_endline "ok 38 HEP_OK_TOKEN";
  check 39 "((((())())))(())" [5];
  print_endline "ok 39 HEP_OK_TOKEN";
  check 40 "(((((((((((((((())))))))))))))))" [16];
  print_endline "ok 40 HEP_OK_TOKEN";
  check 41 "((((((((((((())()()()))()))))(()))(())))))" [13];
  print_endline "ok 41 HEP_OK_TOKEN";
  check 42 "(((((((())((((())(())))))))())))()" [11];
  print_endline "ok 42 HEP_OK_TOKEN";
  check 43 "((((())((())))()(())))" [6];
  print_endline "ok 43 HEP_OK_TOKEN";
  check 44 "((((((((((()))))))((()))()))))" [11];
  print_endline "ok 44 HEP_OK_TOKEN";
  check 45 "(()(())())" [3];
  print_endline "ok 45 HEP_OK_TOKEN";
  check 46 "()" [1];
  print_endline "ok 46 HEP_OK_TOKEN";
  check 47 "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((())))))))))))" [22];
  print_endline "ok 47 HEP_OK_TOKEN";
  check 48 "((((((((()(()))))))(((()))()))))" [10];
  print_endline "ok 48 HEP_OK_TOKEN";
  check 49 "((((((((((((((()))))))((()))()))))))))" [15];
  print_endline "ok 49 HEP_OK_TOKEN";
  ()

let chunk_0001 () =
  check 50 "((((((((((((((()))))))((()))())((((((((()(()))))))(((()))())))))))))))" [17];
  print_endline "ok 50 HEP_OK_TOKEN";
  check 51 "((((())())(((((((())((((())(()))))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))))(())(())" [19];
  print_endline "ok 51 HEP_OK_TOKEN";
  check 52 "((((())((()))())(())))" [6];
  print_endline "ok 52 HEP_OK_TOKEN";
  check 53 "((())()())" [3];
  print_endline "ok 53 HEP_OK_TOKEN";
  check 54 "()()()()()((((((((((()))))))((()))()))))()" [11];
  print_endline "ok 54 HEP_OK_TOKEN";
  check 55 "((((((((((())))))((()))))(()))))" [11];
  print_endline "ok 55 HEP_OK_TOKEN";
  check 56 "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((()))))((()(((((((())))))))))())))))()((((())))))))))))" [22];
  print_endline "ok 56 HEP_OK_TOKEN";
  check 57 "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()(((((())))))))))))" [12];
  print_endline "ok 57 HEP_OK_TOKEN";
  check 58 "(((((()()()((()))(())()((()))())))))(()((((((((((()))))))((())))))))" [12];
  print_endline "ok 58 HEP_OK_TOKEN";
  check 59 "((((((()))(()()((())))))))" [8];
  print_endline "ok 59 HEP_OK_TOKEN";
  check 60 "(((((((()))))(()))))" [8];
  print_endline "ok 60 HEP_OK_TOKEN";
  check 61 "()()()()" [1];
  print_endline "ok 61 HEP_OK_TOKEN";
  check 62 "(((((()()()((()))(())()((()))((()())((((((()))(()()((()))))(()))))(())))))))" [14];
  print_endline "ok 62 HEP_OK_TOKEN";
  check 63 "((((((()))(()()((())(((((()()()((()))(())()((()))((()())(())))))))))))))" [14];
  print_endline "ok 63 HEP_OK_TOKEN";
  check 64 "(((())((((((()(()))))))((((((((((((()))))))((())(()))())))((()))))))((()))))" [16];
  print_endline "ok 64 HEP_OK_TOKEN";
  check 65 "((((((((()(())))()))(((())))()))))" [10];
  print_endline "ok 65 HEP_OK_TOKEN";
  check 66 "((((((((((()))))))((()))())))((())()()))" [11];
  print_endline "ok 66 HEP_OK_TOKEN";
  check 67 "(((((((())((((())(())))(((()()((())((()))(()(((((()))()())))))))((((())))((()((((((())))))))))())))))())((((()))))))" [18];
  print_endline "ok 67 HEP_OK_TOKEN";
  check 68 "(((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))((((())())))(())(())((((((((()))))))((())))())))((())()()))" [20];
  print_endline "ok 68 HEP_OK_TOKEN";
  ()

let () =
  chunk_0000 ();
  chunk_0001 ();
  print_endline "OK"
