module Test

open System
open Solution

let check (c: int) (parenString: string) (expected: int64 list) : unit =
    let result = parseNestedParens parenString
    if result <> expected then
        failwithf "case %d: parseNestedParens %A returned %A, expected %A" c parenString result expected

let chunk0000 () =
    check 0 "(()()) ((())) () ((())()())" [2L; 3L; 1L; 3L]
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 "() (()) ((())) (((())))" [1L; 2L; 3L; 4L]
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 "(()(())((())))" [4L]
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 "" []
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 "((()))" [3L]
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 "(())(()())" [2L]
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 "(())(()(()))((()()))" [3L]
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 "(()()(((())))(()(())))()" [5L]
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 "()((()))" [3L]
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 "(())" [2L]
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 "()()()" [1L]
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 "()(())" [2L]
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 "(((())(()(()))((()()))))(()(()))((()()))" [5L]
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 "(()()(()(())((()()(((())))(()(())))())(((()))))(()(())))()" [8L]
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 "((()(())(()(()))((()()))))" [5L]
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 "(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()" [7L]
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 "((()()(((())))(()(())))())((()()))" [6L]
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 "(()()(((())((()()(((())))(()(())))())(((()))))(()(()))))()" [9L]
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 "()(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()((()))" [7L]
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 "((()(())((()(()))((()())))))" [6L]
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))" [11L]
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 "((((((())(())))())((()()()(()(((()(()))))))))()(((())(()(()))((()()()))()))((()))()(()))()" [10L]
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 "()()()()()()" [1L]
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 "((((((()))(()()((()))))(()))))" [8L]
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 "(((())))" [4L]
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 "((()())()())" [3L]
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 "()()()()()" [1L]
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 "((((())()))()(()))(())" [5L]
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 "((())()()()((((())(())))))" [6L]
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 "(((((((()()()((()))(())()((()))((()())(())))))))()())()())" [10L]
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 "((((())())))(())(())" [5L]
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 "()(((())))" [4L]
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 "(((((((())))))))" [8L]
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 "(((((()(((()))))(()))()()())(())))()(())(())" [9L]
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 "((())())()()" [3L]
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 "((())()()((((())(())))))" [6L]
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 "(()(())()())" [3L]
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 "((((())(())))()()())((()))(())" [5L]
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 "((()))()()()" [3L]
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 "((((())())))(())" [5L]
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 "(((((((((((((((())))))))))))))))" [16L]
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 "((((((((((((())()()()))()))))(()))(())))))" [13L]
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 "(((((((())((((())(())))))))())))()" [11L]
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 "((((())((())))()(())))" [6L]
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 "((((((((((()))))))((()))()))))" [11L]
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 "(()(())())" [3L]
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 "()" [1L]
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((())))))))))))" [22L]
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 "((((((((()(()))))))(((()))()))))" [10L]
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 "((((((((((((((()))))))((()))()))))))))" [15L]
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 "((((((((((((((()))))))((()))())((((((((()(()))))))(((()))())))))))))))" [17L]
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 "((((())())(((((((())((((())(()))))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))))(())(())" [19L]
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 "((((())((()))())(())))" [6L]
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 "((())()())" [3L]
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 "()()()()()((((((((((()))))))((()))()))))()" [11L]
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 "((((((((((())))))((()))))(()))))" [11L]
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((()))))((()(((((((())))))))))())))))()((((())))))))))))" [22L]
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()(((((())))))))))))" [12L]
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 "(((((()()()((()))(())()((()))())))))(()((((((((((()))))))((())))))))" [12L]
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 "((((((()))(()()((())))))))" [8L]
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 "(((((((()))))(()))))" [8L]
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 "()()()()" [1L]
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 "(((((()()()((()))(())()((()))((()())((((((()))(()()((()))))(()))))(())))))))" [14L]
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 "((((((()))(()()((())(((((()()()((()))(())()((()))((()())(())))))))))))))" [14L]
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 "(((())((((((()(()))))))((((((((((((()))))))((())(()))())))((()))))))((()))))" [16L]
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 "((((((((()(())))()))(((())))()))))" [10L]
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 "((((((((((()))))))((()))())))((())()()))" [11L]
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 "(((((((())((((())(())))(((()()((())((()))(()(((((()))()())))))))((((())))((()((((((())))))))))())))))())((((()))))))" [18L]
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 "(((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))((((())())))(())(())((((((((()))))))((())))())))((())()()))" [20L]
    printfn "ok 68 HEP_OK_TOKEN"
    ()

[<EntryPoint>]
let main _ =
    chunk0000 ()
    chunk0001 ()
    printfn "OK"
    0
