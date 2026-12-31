module Test

open System
open Solution

let check (c: int) (n: int64) (expected: int64) : unit =
    let result = primeFib n

    if result <> expected then
        failwithf "case %d: got %d, expected %d" c result expected

let chunk0000 () =
    check 0 (1L) (2L)
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 (2L) (3L)
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 (3L) (5L)
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 (4L) (13L)
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 (5L) (89L)
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 (6L) (233L)
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 (7L) (1597L)
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 (8L) (28657L)
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 (9L) (514229L)
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 (10L) (433494437L)
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 (11L) (2971215073L)
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 (12L) (99194853094755497L)
    printfn "ok 11 HEP_OK_TOKEN"
    ()

[<EntryPoint>]
let main _ =
    chunk0000 ()
    printfn "OK"
    0
