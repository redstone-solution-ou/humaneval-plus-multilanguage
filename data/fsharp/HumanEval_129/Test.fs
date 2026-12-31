module Test

open System
open Solution

let check (c: int) (grid: int64 list list) (k: int64) (expected: int64 list) : unit =
    let result = minPath grid k
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected

let chunk0000 () =
    check 0 [[1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L; 9L]] 3L [1L; 2L; 1L]
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 [[5L; 9L; 3L]; [4L; 1L; 6L]; [7L; 8L; 2L]] 1L [1L]
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 [[1L; 2L; 3L; 4L]; [5L; 6L; 7L; 8L]; [9L; 10L; 11L; 12L]; [13L; 14L; 15L; 16L]] 4L [1L; 2L; 1L; 2L]
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 [[6L; 4L; 13L; 10L]; [5L; 7L; 12L; 1L]; [3L; 16L; 11L; 15L]; [8L; 14L; 9L; 2L]] 7L [1L; 10L; 1L; 10L; 1L; 10L; 1L]
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 [[8L; 14L; 9L; 2L]; [6L; 4L; 13L; 15L]; [5L; 7L; 1L; 12L]; [3L; 10L; 11L; 16L]] 5L [1L; 7L; 1L; 7L; 1L]
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 [[11L; 8L; 7L; 2L]; [5L; 16L; 14L; 4L]; [9L; 3L; 15L; 6L]; [12L; 13L; 10L; 1L]] 9L [1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L]
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 [[12L; 13L; 10L; 1L]; [9L; 3L; 15L; 6L]; [5L; 16L; 14L; 4L]; [11L; 8L; 7L; 2L]] 12L [1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L]
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 [[2L; 7L; 4L]; [3L; 1L; 5L]; [6L; 8L; 9L]] 8L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L]
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 [[6L; 1L; 5L]; [3L; 8L; 9L]; [2L; 7L; 4L]] 8L [1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L]
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 [[1L; 2L]; [3L; 4L]] 10L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 [[1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L; 9L]] 1L [1L]
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 [[1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L; 9L]] 9L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 [[9L; 8L; 7L]; [6L; 5L; 4L]; [3L; 2L; 1L]] 3L [1L; 2L; 1L]
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 [[2L; 3L; 4L]; [5L; 6L; 7L]; [8L; 9L; 1L]] 5L [1L; 7L; 1L; 7L; 1L]
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 [[5L; 4L; 7L]; [2L; 1L; 8L]; [3L; 6L; 9L]] 4L [1L; 2L; 1L; 2L]
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 [[1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L; 9L]] 5L [1L; 2L; 1L; 2L; 1L]
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 [[1L; 5L; 3L]; [4L; 2L; 6L]; [7L; 8L; 9L]] 4L [1L; 4L; 1L; 4L]
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 [[1L; 4L; 7L]; [2L; 5L; 8L]; [3L; 6L; 9L]] 6L [1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 [[1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L; 9L]] 15L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 [[1L; 5L; 3L]; [4L; 2L; 6L]; [7L; 8L; 9L]] 2L [1L; 4L]
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 [[2L; 3L; 4L]; [5L; 6L; 7L]; [8L; 9L; 1L]] 13L [1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L]
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 [[1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L; 9L]] 6L [1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 [[2L; 3L; 4L]; [5L; 6L; 7L]; [8L; 9L; 1L]] 4L [1L; 7L; 1L; 7L]
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 [[1L; 4L; 7L]; [2L; 5L; 8L]; [3L; 6L; 9L]] 5L [1L; 2L; 1L; 2L; 1L]
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 [[1L; 4L; 7L]; [2L; 5L; 8L]; [3L; 6L; 9L]] 7L [1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 [[2L; 3L; 4L]; [5L; 6L; 7L]; [8L; 9L; 1L]] 18L [1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L]
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 [[1L; 4L; 7L]; [2L; 5L; 8L]; [3L; 6L; 9L]] 9L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 [[1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L; 9L]] 10L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 [[1L; 5L; 3L]; [4L; 2L; 6L]; [7L; 8L; 9L]] 3L [1L; 4L; 1L]
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 [[5L; 4L; 7L]; [2L; 1L; 8L]; [3L; 6L; 9L]] 12L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 [[2L; 3L; 4L]; [5L; 6L; 7L]; [8L; 9L; 1L]] 1L [1L]
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 [[1L; 4L; 7L]; [2L; 5L; 8L]; [3L; 6L; 9L]] 20L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 [[1L; 4L; 7L]; [2L; 5L; 8L]; [3L; 6L; 9L]] 19L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 [[1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L; 9L]] 20L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 [[2L; 3L; 4L]; [5L; 6L; 7L]; [8L; 9L; 1L]] 17L [1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L]
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 [[1L; 4L; 7L]; [2L; 5L; 8L]; [3L; 6L; 9L]] 17L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 [[2L; 3L; 4L]; [5L; 6L; 7L]; [8L; 9L; 1L]] 3L [1L; 7L; 1L]
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 [[2L; 3L; 4L]; [5L; 6L; 7L]; [8L; 9L; 1L]] 6L [1L; 7L; 1L; 7L; 1L; 7L]
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 [[1L; 4L; 7L]; [2L; 5L; 8L]; [3L; 6L; 9L]] 13L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 [[1L; 4L; 7L]; [2L; 5L; 8L]; [3L; 6L; 9L]] 14L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 [[2L; 3L; 4L]; [5L; 6L; 7L]; [8L; 9L; 1L]] 2L [1L; 7L]
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 [[1L; 4L; 7L]; [2L; 5L; 8L]; [3L; 6L; 9L]] 21L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 [[2L; 3L; 4L]; [5L; 6L; 7L]; [8L; 9L; 1L]] 12L [1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L]
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 [[5L; 4L; 7L]; [2L; 1L; 8L]; [3L; 6L; 9L]] 1L [1L]
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 [[2L; 3L; 4L]; [5L; 6L; 7L]; [8L; 9L; 1L]] 15L [1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L; 7L; 1L]
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 16L [1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L]
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 [[1L; 5L; 9L; 13L]; [2L; 6L; 10L; 14L]; [3L; 7L; 11L; 15L]; [4L; 8L; 12L; 16L]] 16L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 [[2L; 7L; 4L]; [3L; 1L; 5L]; [6L; 8L; 9L]] 1L [1L]
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 5L [1L; 3L; 1L; 3L; 1L]
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 10L [1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L]
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 [[1L; 2L; 3L; 4L; 5L]; [6L; 7L; 8L; 9L; 10L]; [11L; 12L; 13L; 14L; 15L]; [16L; 17L; 18L; 19L; 20L]; [21L; 22L; 23L; 24L; 25L]] 20L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 10L [1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L]
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 [[1L; 2L]; [3L; 4L]] 2L [1L; 2L]
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 [[1L; 2L; 3L; 4L; 5L]; [6L; 7L; 8L; 9L; 10L]; [11L; 12L; 13L; 14L; 15L]; [16L; 17L; 18L; 19L; 20L]; [21L; 22L; 23L; 24L; 25L]] 1L [1L]
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 [[1L; 2L; 3L; 4L; 5L]; [6L; 7L; 8L; 9L; 10L]; [11L; 12L; 13L; 14L; 15L]; [16L; 17L; 18L; 19L; 20L]; [21L; 22L; 23L; 24L; 25L]] 9L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 [[1L; 2L]; [3L; 4L]] 3L [1L; 2L; 1L]
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 8L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L]
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 11L [1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L]
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 [[1L; 2L]; [3L; 4L]] 24L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 11L [1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L]
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 6L [1L; 3L; 1L; 3L; 1L; 3L]
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 4L [1L; 5L; 1L; 5L]
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 10L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L]
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 9L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L]
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 15L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L]
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 [[1L; 2L]; [3L; 4L]] 18L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 14L [1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L]
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 5L [1L; 5L; 1L; 5L; 1L]
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 23L [1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L]
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 6L [1L; 4L; 1L; 4L; 1L; 4L]
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 [[1L; 2L; 3L; 4L; 5L]; [6L; 7L; 8L; 9L; 10L]; [11L; 12L; 13L; 14L; 15L]; [16L; 17L; 18L; 19L; 20L]; [21L; 22L; 23L; 24L; 25L]] 8L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 9L [1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L]
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 15L [1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L]
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 18L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L]
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 9L [1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L]
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 4L [1L; 4L; 1L; 4L]
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 [[1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L; 9L]] 21L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 17L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L]
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 25L [1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L]
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 16L [1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L]
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 [[1L; 2L; 3L; 4L; 5L]; [6L; 7L; 8L; 9L; 10L]; [11L; 12L; 13L; 14L; 15L]; [16L; 17L; 18L; 19L; 20L]; [21L; 22L; 23L; 24L; 25L]] 7L [1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 19L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L]
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 3L [1L; 3L; 1L]
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 21L [1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L]
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 5L [1L; 4L; 1L; 4L; 1L]
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 9L [1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L]
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 14L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L]
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 7L [1L; 4L; 1L; 4L; 1L; 4L; 1L]
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 11L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L]
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 [[1L; 2L; 3L; 4L; 5L]; [6L; 7L; 8L; 9L; 10L]; [11L; 12L; 13L; 14L; 15L]; [16L; 17L; 18L; 19L; 20L]; [21L; 22L; 23L; 24L; 25L]] 2L [1L; 2L]
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 [[1L; 2L; 3L; 4L; 5L]; [6L; 7L; 8L; 9L; 10L]; [11L; 12L; 13L; 14L; 15L]; [16L; 17L; 18L; 19L; 20L]; [21L; 22L; 23L; 24L; 25L]] 22L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 [[1L; 2L]; [3L; 4L]] 25L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 7L [1L; 3L; 1L; 3L; 1L; 3L; 1L]
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 [[1L; 2L]; [3L; 4L]] 17L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 12L [1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L]
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 [[2L; 7L; 4L]; [3L; 1L; 5L]; [6L; 8L; 9L]] 20L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L]
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 17L [1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L]
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 2L [1L; 5L]
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 [[1L; 2L; 3L; 4L; 5L]; [6L; 7L; 8L; 9L; 10L]; [11L; 12L; 13L; 14L; 15L]; [16L; 17L; 18L; 19L; 20L]; [21L; 22L; 23L; 24L; 25L]] 13L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 16L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L]
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 24L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L]
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 [[1L; 2L]; [3L; 4L]] 19L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 13L [1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L]
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 13L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L]
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 24L [1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L]
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 [[2L; 7L; 4L]; [3L; 1L; 5L]; [6L; 8L; 9L]] 9L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L]
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 [[1L; 5L; 9L; 13L]; [2L; 6L; 10L; 14L]; [3L; 7L; 11L; 15L]; [4L; 8L; 12L; 16L]] 22L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 12L [1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L]
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 [[1L; 2L]; [3L; 4L]] 16L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 [[2L; 7L; 4L]; [3L; 1L; 5L]; [6L; 8L; 9L]] 19L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L]
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 10L [1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L]
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 [[1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L; 9L]] 4L [1L; 2L; 1L; 2L]
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 3L [1L; 5L; 1L]
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 [[1L; 2L]; [3L; 4L]] 22L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 22L [1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L]
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 24L [1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L]
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 23L [1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L]
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 23L [1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L]
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 22L [1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L]
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 [[1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L; 9L]] 19L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 [[1L; 2L]; [3L; 4L]] 5L [1L; 2L; 1L; 2L; 1L]
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 [[1L; 2L; 3L; 4L; 5L]; [6L; 7L; 8L; 9L; 10L]; [11L; 12L; 13L; 14L; 15L]; [16L; 17L; 18L; 19L; 20L]; [21L; 22L; 23L; 24L; 25L]] 10L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 [[1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L; 9L]] 12L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 1L [1L]
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 8L [1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L]
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 [[1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L; 9L]] 25L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 [[2L; 7L; 4L]; [3L; 1L; 5L]; [6L; 8L; 9L]] 18L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L]
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 [[1L; 2L; 3L; 4L; 5L]; [6L; 7L; 8L; 9L; 10L]; [11L; 12L; 13L; 14L; 15L]; [16L; 17L; 18L; 19L; 20L]; [21L; 22L; 23L; 24L; 25L]] 23L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 11L [1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L]
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 2L [1L; 6L]
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 12L [1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L]
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 7L [1L; 6L; 1L; 6L; 1L; 6L; 1L]
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 [[1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L; 9L]] 11L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 18L [1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L]
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 [[1L; 5L; 9L; 13L]; [2L; 6L; 10L; 14L]; [3L; 7L; 11L; 15L]; [4L; 8L; 12L; 16L]] 8L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 [[1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L; 9L]] 18L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 [[1L; 2L]; [3L; 4L]] 21L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 21L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L]
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 24L [1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L]
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 [[1L; 5L; 9L; 13L]; [2L; 6L; 10L; 14L]; [3L; 7L; 11L; 15L]; [4L; 8L; 12L; 16L]] 2L [1L; 2L]
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 2L [1L; 4L]
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 12L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L]
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 8L [1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L]
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 21L [1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L]
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 [[1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L; 9L]] 16L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 19L [1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L]
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 [[1L; 2L]; [3L; 4L]] 1L [1L]
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 [[1L; 2L]; [3L; 4L]] 4L [1L; 2L; 1L; 2L]
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 [[1L; 2L; 3L; 4L; 5L]; [6L; 7L; 8L; 9L; 10L]; [11L; 12L; 13L; 14L; 15L]; [16L; 17L; 18L; 19L; 20L]; [21L; 22L; 23L; 24L; 25L]] 16L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 [[1L; 2L]; [3L; 4L]] 7L [1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 4L [1L; 3L; 1L; 3L]
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 19L [1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L]
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 [[1L; 5L; 9L; 13L]; [2L; 6L; 10L; 14L]; [3L; 7L; 11L; 15L]; [4L; 8L; 12L; 16L]] 17L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 [[1L; 2L]; [3L; 4L]] 6L [1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 18L [1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L]
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 6L [1L; 5L; 1L; 5L; 1L; 5L]
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 [[1L; 2L]; [3L; 4L]] 23L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 14L [1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L]
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 18L [1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L]
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 [[1L; 5L; 9L; 13L]; [2L; 6L; 10L; 14L]; [3L; 7L; 11L; 15L]; [4L; 8L; 12L; 16L]] 9L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 7L [1L; 5L; 1L; 5L; 1L; 5L; 1L]
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 23L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L]
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 [[1L; 2L]; [3L; 4L]] 8L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 17L [1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L]
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 22L [1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L]
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 20L [1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L]
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 [[1L; 5L; 9L; 13L]; [2L; 6L; 10L; 14L]; [3L; 7L; 11L; 15L]; [4L; 8L; 12L; 16L]] 15L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 [[1L; 2L; 3L; 4L; 5L]; [6L; 7L; 8L; 9L; 10L]; [11L; 12L; 13L; 14L; 15L]; [16L; 17L; 18L; 19L; 20L]; [21L; 22L; 23L; 24L; 25L]] 14L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 [[1L; 5L; 9L; 13L]; [2L; 6L; 10L; 14L]; [3L; 7L; 11L; 15L]; [4L; 8L; 12L; 16L]] 14L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 8L [1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L]
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 1L [1L]
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 [[1L; 2L]; [3L; 4L]] 11L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 [[1L; 5L; 9L; 13L]; [2L; 6L; 10L; 14L]; [3L; 7L; 11L; 15L]; [4L; 8L; 12L; 16L]] 3L [1L; 2L; 1L]
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 1L [1L]
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 2L [1L; 3L]
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 6L [1L; 6L; 1L; 6L; 1L; 6L]
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 15L [1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L]
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 22L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L]
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 [[1L; 2L]; [3L; 4L]] 12L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 14L [1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L]
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 [[1L; 2L]; [3L; 4L]] 9L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 [[1L; 2L; 3L; 4L; 5L]; [6L; 7L; 8L; 9L; 10L]; [11L; 12L; 13L; 14L; 15L]; [16L; 17L; 18L; 19L; 20L]; [21L; 22L; 23L; 24L; 25L]] 21L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 [[1L; 2L]; [3L; 4L]] 20L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L]
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 [[10L; 7L; 14L; 1L]; [15L; 9L; 8L; 5L]; [12L; 6L; 2L; 16L]; [13L; 11L; 3L; 4L]] 20L [1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L; 1L; 5L]
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 [[2L; 7L; 4L]; [3L; 1L; 5L]; [6L; 8L; 9L]] 11L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L]
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 [[1L; 5L; 9L; 13L]; [2L; 6L; 10L; 14L]; [3L; 7L; 11L; 15L]; [4L; 8L; 12L; 16L]] 4L [1L; 2L; 1L; 2L]
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 [[1L; 5L; 9L; 13L]; [2L; 6L; 10L; 14L]; [3L; 7L; 11L; 15L]; [4L; 8L; 12L; 16L]] 11L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 [[1L; 5L; 9L; 13L]; [2L; 6L; 10L; 14L]; [3L; 7L; 11L; 15L]; [4L; 8L; 12L; 16L]] 13L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 [[2L; 7L; 4L]; [3L; 1L; 5L]; [6L; 8L; 9L]] 23L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L]
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 [[2L; 7L; 4L]; [3L; 1L; 5L]; [6L; 8L; 9L]] 4L [1L; 3L; 1L; 3L]
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 [[1L; 6L; 13L; 14L]; [9L; 8L; 7L; 16L]; [12L; 10L; 2L; 11L]; [5L; 4L; 3L; 15L]] 25L [1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L; 6L; 1L]
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 [[1L; 3L; 5L; 7L]; [9L; 11L; 13L; 15L]; [2L; 4L; 6L; 8L]; [10L; 12L; 14L; 16L]] 20L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L]
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 20L [1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L; 1L; 4L]
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 1L [1L]
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 [[2L; 7L; 4L]; [3L; 1L; 5L]; [6L; 8L; 9L]] 14L [1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L; 1L; 3L]
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 [[10L; 5L; 20L; 14L; 16L]; [7L; 11L; 12L; 17L; 9L]; [13L; 19L; 1L; 15L; 8L]; [3L; 18L; 4L; 6L; 2L]; [22L; 21L; 23L; 24L; 25L]] 3L [1L; 4L; 1L]
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 [[1L; 2L; 3L; 4L; 5L]; [6L; 7L; 8L; 9L; 10L]; [11L; 12L; 13L; 14L; 15L]; [16L; 17L; 18L; 19L; 20L]; [21L; 22L; 23L; 24L; 25L]] 17L [1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L; 2L; 1L]
    printfn "ok 196 HEP_OK_TOKEN"
    ()

[<EntryPoint>]
let main _ =
    chunk0000 ()
    chunk0001 ()
    chunk0002 ()
    chunk0003 ()
    printfn "OK"
    0
