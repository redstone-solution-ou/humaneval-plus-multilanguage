module Test

open System
open Solution

let check (c: int) (n: int64) (expected: int64) : unit =
    let result = fib n
    if result <> expected then
        failwithf "case %d: fib %d returned %d, expected %d" c n result expected

let chunk0000 () =
    check 0 10L 55L
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 1L 1L
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 8L 21L
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 11L 89L
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 12L 144L
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 0L 0L
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 0L 0L
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 1L 1L
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 16L 987L
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 2L 1L
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 17L 1597L
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 15L 610L
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 14L 377L
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 63L 6557470319842L
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 64L 10610209857723L
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 13L 233L
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 3L 2L
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 71L 308061521170129L
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 72L 498454011879264L
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 70L 190392490709135L
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 35L 9227465L
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 62L 4052739537881L
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 69L 117669030460994L
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 36L 14930352L
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 34L 5702887L
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 61L 2504730781961L
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 67L 44945570212853L
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 4L 3L
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 5L 5L
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 66L 27777890035288L
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 65L 17167680177565L
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 74L 1304969544928657L
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 73L 806515533049393L
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 75L 2111485077978050L
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 44L 701408733L
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 28L 317811L
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 18L 2584L
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 6L 8L
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 45L 1134903170L
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 68L 72723460248141L
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 29L 514229L
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 7L 13L
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 27L 196418L
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 86L 420196140727489673L
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 60L 1548008755920L
    printfn "ok 44 HEP_OK_TOKEN"
    ()

[<EntryPoint>]
let main _ =
    chunk0000 ()
    printfn "OK"
    0
