module Test

open System
open Solution

let check (c: int) (lst: int64 list list) (x: int64) (expected: (int64 * int64) list) : unit =
    let result = getRow lst x
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected

let chunk0000 () =
    check 0 [[1L; 2L; 3L; 4L; 5L; 6L]; [1L; 2L; 3L; 4L; 1L; 6L]; [1L; 2L; 3L; 4L; 5L; 1L]] (1L) [(0L, 0L); (1L, 4L); (1L, 0L); (2L, 5L); (2L, 0L)]
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 [[1L; 2L; 3L; 4L; 5L; 6L]; [1L; 2L; 3L; 4L; 5L; 6L]; [1L; 2L; 3L; 4L; 5L; 6L]; [1L; 2L; 3L; 4L; 5L; 6L]; [1L; 2L; 3L; 4L; 5L; 6L]; [1L; 2L; 3L; 4L; 5L; 6L]] (2L) [(0L, 1L); (1L, 1L); (2L, 1L); (3L, 1L); (4L, 1L); (5L, 1L)]
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 [[1L; 2L; 3L; 4L; 5L; 6L]; [1L; 2L; 3L; 4L; 5L; 6L]; [1L; 1L; 3L; 4L; 5L; 6L]; [1L; 2L; 1L; 4L; 5L; 6L]; [1L; 2L; 3L; 1L; 5L; 6L]; [1L; 2L; 3L; 4L; 1L; 6L]; [1L; 2L; 3L; 4L; 5L; 1L]] (1L) [(0L, 0L); (1L, 0L); (2L, 1L); (2L, 0L); (3L, 2L); (3L, 0L); (4L, 3L); (4L, 0L); (5L, 4L); (5L, 0L); (6L, 5L); (6L, 0L)]
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 [] (1L) []
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 [[1L]] (2L) []
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 [[]; [1L]; [1L; 2L; 3L]] (3L) [(2L, 2L)]
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 [[]; []; []; []] (10L) []
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 [[1L; 2L; 3L]; [4L; 5L; 6L]] (5L) [(1L, 1L)]
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 [[1L; 1L]; [1L; 2L; 3L]; [4L; 5L; 6L; 7L]] (1L) [(0L, 1L); (0L, 0L); (1L, 0L)]
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 [[1L; 0L; 4L]; [4L; 8L; (-1L); 1L]; [0L]; [5L; 5L; 5L; (-3L)]] (0L) [(0L, 1L); (2L, 0L)]
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 [[0L; 0L; 0L; 0L; 0L]; [0L; 1L; 2L]; [0L; 1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L]; []; [0L; 0L; 0L]] (0L) [(0L, 4L); (0L, 3L); (0L, 2L); (0L, 1L); (0L, 0L); (1L, 0L); (2L, 0L); (4L, 2L); (4L, 1L); (4L, 0L)]
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 [[1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L]] (3L) [(0L, 2L)]
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 [] (5L) []
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 [[]; []; []] (1L) []
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 [[1L; 2L]; [2L; 3L; 4L]; [4L; 5L; 6L; 7L]; [7L; 8L; 9L; 10L; 11L]] (4L) [(1L, 2L); (2L, 0L)]
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 [[1L; 1L; 1L; 1L]; [2L; 2L; 2L; 2L; 2L]; [3L; 3L; 3L]; [4L; 4L]; [5L; 5L; 5L; 5L; 5L; 5L; 5L; 5L]] (5L) [(4L, 7L); (4L, 6L); (4L, 5L); (4L, 4L); (4L, 3L); (4L, 2L); (4L, 1L); (4L, 0L)]
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 [[1L; 2L]; [2L; 3L; 4L]; [4L; 5L; 6L; 6L; 7L]; [4L; 5L; 6L; 6L; 7L]; [7L; 8L; 9L; 10L; 11L]; [2L; 3L; 4L]] (4L) [(1L, 2L); (2L, 0L); (3L, 0L); (5L, 2L)]
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 [[]; []; []] (6L) []
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 [[0L; 0L; 0L; 0L; 0L]; [0L; 1L; 2L]; [0L; 1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L]; []; [0L; 0L; 0L]] ((-1L)) []
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 [[3L; 1L; 2L; 3L]; [4L; 5L; 6L]] (5L) [(1L, 1L)]
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 [[1L; 1L; 1L; 1L]; [2L; 2L; 2L; 2L; 2L]; [3L; 3L; 3L]; [4L; 4L]; [5L; 5L; 5L; 5L; 5L; 5L; 5L; 5L]; [2L; 2L; 2L; 2L; 2L]] (5L) [(4L, 7L); (4L, 6L); (4L, 5L); (4L, 4L); (4L, 3L); (4L, 2L); (4L, 1L); (4L, 0L)]
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 [[]; []; []; []] (6L) []
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 [[]; [0L; 1L; 1L]; []] (0L) [(1L, 0L)]
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 [[1L; 2L]; [2L; 3L; 4L]; [4L; 5L; 6L; 7L]; [7L; 8L; 9L; 10L; 11L]; [7L; 8L; 9L; 10L; 11L]] (4L) [(1L, 2L); (2L, 0L)]
    printfn "ok 23 HEP_OK_TOKEN"
    check 25 [[]; [0L; 1L; 1L]; []] ((-1L)) []
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 [[1L; 2L]; [2L; 3L; 4L]; [4L; 5L; 6L; 7L]; [7L; 8L; 9L; 10L; 11L]] (9L) [(3L, 2L)]
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 [[0L; 0L; 0L; 0L; 0L]; [0L; 1L; 2L]; [0L; 1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L]; []; [(-1L); 0L; 0L; 0L; 0L]] (3L) [(2L, 3L)]
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 [[1L; 2L; 3L]; [7L; 8L; 7L]] (3L) [(0L, 2L)]
    printfn "ok 28 HEP_OK_TOKEN"
    check 30 [[0L; 0L; 0L; 0L; 0L]; [0L; 1L; 2L]; [0L; 1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L]; [0L; 0L; 0L]] ((-1L)) []
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 [[0L; 0L; 0L; 0L; 0L]; [0L; 1L; 2L]; [0L; 1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L]; [0L; 0L; 0L]; [0L; 1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L]] (0L) [(0L, 4L); (0L, 3L); (0L, 2L); (0L, 1L); (0L, 0L); (1L, 0L); (2L, 0L); (3L, 2L); (3L, 1L); (3L, 0L); (4L, 0L)]
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 [[3L; 1L; 2L; 3L]; [4L; 5L; 6L]; [3L; 1L; 2L; 3L]] (5L) [(1L, 1L)]
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 [[0L; 0L; 0L; 0L; 0L]; [0L; 1L; 2L]; [0L; 1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L]; [0L; 0L; 0L]; [0L; 0L; 0L; 0L; 0L]; [0L; 0L; 0L]] ((-1L)) []
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 [[]; []; [(-3L); 35L; 54L; 0L; (-3L); (-92L); 68L; 7L]; []; []] (0L) [(2L, 3L)]
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 [[1L; 2L]; [2L; 3L; 4L]; [4L; 5L; 6L; 7L]] (9L) []
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 [[3L; 1L; 2L; 3L]; [4L; 5L; 6L]] (8L) []
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 [[1L; 1L]; [1L; 11L; 3L]; [1L; 11L; 3L]; [4L; 5L; 6L; 7L]] (1L) [(0L, 1L); (0L, 0L); (1L, 0L); (2L, 0L)]
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 [[3L; 1L; 2L; 3L]; [4L; 5L; 6L]; [3L; 1L; 2L; 3L]; [4L; 5L; 6L]] (5L) [(1L, 1L); (3L, 1L)]
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 [[0L]] (1L) []
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 [[1L]] (1L) [(0L, 0L)]
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 [[1L; 2L]; [2L; 1L; 3L]; [1L; 3L; 2L; 1L]; [2L; 1L; 1L]] (1L) [(0L, 0L); (1L, 1L); (2L, 3L); (2L, 0L); (3L, 2L); (3L, 1L)]
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 [[1L; 2L]; [2L; 1L; 3L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]] (7L) []
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 [[1L; 5L; 3L; 5L; 7L; 5L; 9L; 5L; 11L; 5L; 13L; 5L]] (5L) [(0L, 11L); (0L, 9L); (0L, 7L); (0L, 5L); (0L, 3L); (0L, 1L)]
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 [[]; []; []; []; []] (1L) []
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 [[]; []; []; []; []] (10L) []
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 [[1L]; [1L]; [1L]; [1L]] (1L) [(0L, 0L); (1L, 0L); (2L, 0L); (3L, 0L)]
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 [[1L]; [1L]; [1L]; [1L]] (2L) []
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 [[1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]] (2L) [(0L, 1L); (1L, 1L); (2L, 1L); (3L, 1L); (4L, 1L)]
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 [[2L; 0L]] (1L) []
    printfn "ok 49 HEP_OK_TOKEN"
    check 50 [[1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]] (3L) [(0L, 2L); (1L, 0L); (2L, 2L); (3L, 0L); (4L, 2L)]
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 [[]] (1L) []
    printfn "ok 51 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 52 [[1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]] (10L) []
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 [[]; []] (0L) []
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 [[1L; 2L]; [2L; 1L; 3L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]] (10L) []
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 [[]] (0L) []
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 [[1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 9L; 3L]; [1L; 2L; 9L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]] (3L) [(0L, 2L); (1L, 0L); (2L, 3L); (3L, 3L); (4L, 0L); (5L, 2L)]
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 [[]; []] ((-98L)) []
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 [[1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]] (62L) []
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 [[0L]] (0L) [(0L, 0L)]
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 [[]; []; []; []] (1L) []
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 [[1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]] ((-27L)) []
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 [[1L; 2L]; [2L; 1L; 3L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]] ((-27L)) []
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 [[]; []; []; []; []] (0L) []
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 [[]; []; [1L]; [1L]; [1L]] (0L) []
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 [[3L; 2L; 1L]; [1L; 2L; 9L; 3L]; [1L; 2L; 9L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]] (7L) []
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 [[1L; 3L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]] (62L) []
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 [[4L; 3L; 2L; 5L]; [2L; 1L; 6L]] ((-27L)) []
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 [[1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]] (4L) []
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 [[1L; 2L; 7L]; [3L; 2L; 1L]; [1L; 2L; 7L]; [1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L]] (10L) []
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 [[3L; 2L; 1L]; [1L; 2L; 9L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]] (8L) []
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 [[1L]; [1L]; [1L]] (1L) [(0L, 0L); (1L, 0L); (2L, 0L)]
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 [[1L; 2L]; [2L; 1L; 3L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]] (8L) []
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 [[1L; 5L]; [2L; 1L; 3L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]] (10L) []
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 [[1L; 2L]; [2L; 1L; 3L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]] (9L) []
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 [[]] (7L) []
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 [[1L; 2L]; [2L; 1L; 3L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]] (49L) []
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 [[1L; 2L]; [2L; 1L; 3L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]; [2L; 1L; 6L]] (0L) []
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 [[1L; 0L; 0L]; []; []; []; []; []] (1L) [(0L, 0L)]
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 [[1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]] (5L) []
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 [[1L; 2L]; [2L; 1L; 3L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]; [2L; 1L; 6L]] (9L) []
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 [[0L]] (9L) []
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 [[1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 1L; 3L]; [1L; 2L; 1L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]] (5L) []
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 [[1L; 2L]; [2L; 1L; 3L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]] (34L) []
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 [] ((-89L)) []
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 [[]; []; []; []; []] (2L) []
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 [[1L; 2L; 3L]; [1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]] (5L) []
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 [] (10L) []
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 [[1L; 2L]; [2L; 1L; 3L]; [2L; 1L; 1L]] (1L) [(0L, 0L); (1L, 1L); (2L, 2L); (2L, 1L)]
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 [[3L; 2L; 1L]; [3L; 2L; 2L]; [1L; 2L; 9L; 3L]; [3L; 2L; 2L]; [1L; 2L; 3L]] (8L) []
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 [[1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [3L; 2L; 1L]] ((-27L)) []
    printfn "ok 90 HEP_OK_TOKEN"
    check 92 [[]; []; []; []; []] (62L) []
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 [[]; []; []; []; []; []] ((-98L)) []
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 [[1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]] (34L) []
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 [[]] (6L) []
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 [] (6L) []
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 [[1L; 5L; 3L; 5L; (-66L); 5L; 9L; 5L; 11L; 5L; 13L; 5L]] (5L) [(0L, 11L); (0L, 9L); (0L, 7L); (0L, 5L); (0L, 3L); (0L, 1L)]
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 [[1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [3L; 2L; 1L]] (3L) [(0L, 2L); (1L, 0L); (2L, 2L); (3L, 0L); (4L, 2L); (5L, 0L)]
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 [[4L; 3L; 2L; 5L]] ((-27L)) []
    printfn "ok 99 HEP_OK_TOKEN"
    check 100 [[1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 1L; 3L]; [1L; 2L; 1L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [1L; 2L; 3L]] (5L) []
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 [[1L; 0L; 0L]; []; []; []; []; []] (9L) []
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 [[1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]] (74L) []
    printfn "ok 102 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 103 [[1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [1L; 2L; 3L]] (4L) []
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 [[1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]] (45L) []
    printfn "ok 104 HEP_OK_TOKEN"
    check 106 [[0L; 1L; 0L; 1L; 1L; 0L; 1L; 0L]; [1L; 0L; 0L]; []; []; []; []; []] (1L) [(0L, 6L); (0L, 4L); (0L, 3L); (0L, 1L); (1L, 0L)]
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 [[1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [3L; 2L; 1L]] ((-26L)) []
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 [[1L; 2L]; [1L; 1L]; [2L; 1L; 3L]; [1L; 1L]] (1L) [(0L, 0L); (1L, 1L); (1L, 0L); (2L, 1L); (3L, 1L); (3L, 0L)]
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 [[1L; 2L]; [2L; 1L; 3L]; [4L; 3L; 2L; 4L; 5L]; [4L; 3L; 2L; 4L; 5L]; [2L; 1L; 6L]; [2L; 1L; 6L]] (62L) []
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 [[(-6L); (-38L); 25L; 3L; 45L]] (0L) []
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 [[]; []; []] ((-98L)) []
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 [[]; []; []] (0L) []
    printfn "ok 112 HEP_OK_TOKEN"
    check 114 [[1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [3L; 2L; 1L]; [1L; 2L; 3L]; [1L; 2L; 3L]] (2L) [(0L, 1L); (1L, 1L); (2L, 1L); (3L, 1L); (4L, 1L); (5L, 1L)]
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 [] ((-1L)) []
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 [[]; []] (13L) []
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 [[1L; 2L]; [2L; 1L; 3L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]] ((-73L)) []
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 [[]] (8L) []
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 [[1L; 5L]; [2L; 1L; 3L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]] (44L) []
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 [[]; []; []; []] (0L) []
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 [[]; []; []] ((-1L)) []
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 [[]; []; []; []] (4L) []
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 [[5L]] (5L) [(0L, 0L)]
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 [[1L; 2L; 3L]; [4L; 5L; 6L]; [7L; 8L; 9L]] (0L) []
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 [[1L; 1L; 1L]; [1L; 1L; 1L]; [1L; 1L; 1L]] (1L) [(0L, 2L); (0L, 1L); (0L, 0L); (1L, 2L); (1L, 1L); (1L, 0L); (2L, 2L); (2L, 1L); (2L, 0L)]
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 [[1L; 2L; 3L; 4L]; [1L; 2L; 3L]; [1L; 2L]; [1L]] (1L) [(0L, 0L); (1L, 0L); (2L, 0L); (3L, 0L)]
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 [[]; []; []] (5L) []
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 [[1L; 2L; 3L; 4L; 5L]] (3L) [(0L, 2L)]
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 [[1L]; [2L]; [3L]] (2L) [(1L, 0L)]
    printfn "ok 129 HEP_OK_TOKEN"
    check 131 [[1L; 2L]; [2L; 1L; 3L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]] (6L) [(3L, 2L)]
    printfn "ok 131 HEP_OK_TOKEN"
    check 133 [[5L; 3L; 5L; 7L; 5L; 9L; 5L; 11L; 5L; 13L; 5L]] (5L) [(0L, 10L); (0L, 8L); (0L, 6L); (0L, 4L); (0L, 2L); (0L, 0L)]
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 [[(-59L); 0L]] (1L) []
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 [[(-59L); 0L]] (80L) []
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 [[2L; 1L]; [1L; 2L]; [2L; 1L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]; [2L; 1L]] (6L) [(4L, 2L)]
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 [[1L; 0L]; [1L; 0L]] (80L) []
    printfn "ok 137 HEP_OK_TOKEN"
    check 139 [[1L]; [1L]; [1L]; [1L]; [1L]] (1L) [(0L, 0L); (1L, 0L); (2L, 0L); (3L, 0L); (4L, 0L)]
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 [[1L; 5L; 3L; 5L; 7L; 5L; 9L; 5L; 11L; 5L; 13L; 5L; 3L]] (0L) []
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 [[5L; 3L; 5L; 7L; 5L; 9L; 5L; 11L; 5L; 13L; 5L]; [5L; 3L; 5L; 7L; 5L; 9L; 5L; 11L; 5L; 13L; 5L]] (4L) []
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 [] (0L) []
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 [[1L; 2L]; [2L; 1L; 3L]; [1L; 3L; 2L; 1L]; [2L; 1L; 1L]; [1L; 2L]] ((-95L)) []
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 [[1L]; [1L]; [1L]; [1L]] (9L) []
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 [[1L; 5L; 3L; 5L; 7L; 5L; 9L; 5L; 11L; 5L; 13L; 6L; 5L; 3L]] (0L) []
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 [[1L]; [1L]; [1L; 1L]; [1L]] (2L) []
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 [[2L; 1L]; [1L; 2L]; [2L; 1L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]; [2L; 1L]] (7L) []
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 [[1L]; [1L]; [1L]; [1L]; [1L]] (2L) []
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 [[1L]; [1L]; [1L]; [1L]] (0L) []
    printfn "ok 149 HEP_OK_TOKEN"
    check 150 [[2L; 1L]; [1L; 4L; 2L]; [2L; 1L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]; [2L; 1L]] (7L) []
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 [[1L]; [1L]; []; [1L]] (0L) []
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 [[1L]; [1L]] (0L) []
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 [[1L]; [1L]; [1L; 1L]; [1L; 2L]; [1L; 1L]] (3L) []
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 [[1L]] (10L) []
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 [[2L; 1L]; [1L; 2L; 2L]; [2L; 1L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]; [2L; 1L]] (7L) []
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 [[2L; 1L]; [1L; 2L]; [2L; 1L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]; [2L; 1L]] (5L) [(3L, 3L)]
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 [[80L; 2L; 1L]; [80L; 2L; 1L]; [1L; 2L]; [80L; 2L; 1L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]; [80L; 2L; 1L]] (5L) [(4L, 3L)]
    printfn "ok 157 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 158 [[2L; 1L]; [1L; 2L; 2L]; [2L; 1L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]; [2L; 1L]; [2L; 1L]] (7L) []
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 [] (2L) []
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 [[1L]; [1L]; [11L; 1L]; [1L]; [1L]] (2L) []
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 [[2L; 1L]; [1L; 2L; 2L]; [2L; 1L]; [4L; 3L; 2L; 5L]; [2L; 1L]] (8L) []
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 [[1L]; [1L]; [1L; 1L]; [1L]] (7L) []
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 [[1L]; [1L]; [2L; 1L]; [2L; 1L]; [1L]; [2L; 1L]] (11L) []
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 [[2L; 0L; 1L]; [1L; 2L]; [2L; 0L; 1L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]; [2L; 0L; 1L]] (6L) [(4L, 2L)]
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 [[1L; 2L]; [2L; 1L; 3L]; [1L; 3L; 2L; 1L]; [2L; 1L; 1L]; [1L; 2L]] ((-96L)) []
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 [[(-59L); 0L]; [(-59L); 0L]] (80L) []
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 [[]; [1L]; [1L]; [1L]; []] (1L) [(1L, 0L); (2L, 0L); (3L, 0L)]
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 [[2L; 2L]; [1L; 2L]; [2L; 2L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]; [2L; 2L]; [2L; 2L]] (5L) [(3L, 3L)]
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 [[1L]; [1L]; [11L; 1L]; [1L]] (2L) []
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 [[1L; 2L]; [2L; 1L; 3L]; [1L; 3L; 2L; 1L]; [2L; 1L; 1L]; [1L; 2L]; [1L; 2L]] (11L) []
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 [] ((-96L)) []
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 [[1L]; [1L]; [11L; 1L]] (0L) []
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 [[1L]; [1L]; [(-59L); 11L; 1L]] (0L) []
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 [] ((-59L)) []
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 [[1L; 0L]; [1L; 0L]; [1L; 0L]] (81L) []
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 [[1L]; [1L]; [(-59L); 11L; 1L]] (1L) [(0L, 0L); (1L, 0L); (2L, 2L)]
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 [[1L]; [1L; 1L]; [11L; 1L]; [1L; 1L]; [1L]] (2L) []
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 [[2L]; [1L; 2L]; [2L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]; [2L]; [2L]] (5L) [(3L, 3L)]
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 [[2L; 1L]; [1L; 2L; 2L]; [1L; 2L; 2L]; [2L; 1L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]; [2L; 1L]] (7L) []
    printfn "ok 179 HEP_OK_TOKEN"
    check 181 [[1L; 5L; 3L; 5L; 7L; 5L; 9L; 5L; 11L; 5L; 13L; 5L]; [1L; 5L; 3L; 5L; 7L; 5L; 9L; 5L; 11L; 5L; 13L; 5L]] (5L) [(0L, 11L); (0L, 9L); (0L, 7L); (0L, 5L); (0L, 3L); (0L, 1L); (1L, 11L); (1L, 9L); (1L, 7L); (1L, 5L); (1L, 3L); (1L, 1L)]
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 [[1L]; [1L]; [(-59L); 11L; 1L]] (81L) []
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 [[1L]; [1L]; [1L]; [1L]; [1L]] (0L) []
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 [[1L]] (0L) []
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 [[1L]; [1L]; []; [1L]] ((-28L)) []
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 [[1L; 0L]; [1L; 0L]] ((-32L)) []
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 [[5L; 3L; 5L; 7L; 5L; 9L; 5L; 11L; 5L; 13L; 5L]; [5L; 3L; 5L; 7L; 5L; 9L; 5L; 11L; 5L; 13L; 5L]] (5L) [(0L, 10L); (0L, 8L); (0L, 6L); (0L, 4L); (0L, 2L); (0L, 0L); (1L, 10L); (1L, 8L); (1L, 6L); (1L, 4L); (1L, 2L); (1L, 0L)]
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 [[1L; 1L]; [1L]; [1L]; [1L]; [1L; 1L]; [1L]] (2L) []
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 [[]; [1L]; [1L]; [1L]; []; [1L]] (1L) [(1L, 0L); (2L, 0L); (3L, 0L); (5L, 0L)]
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 [[]; []; []; []; []] ((-32L)) []
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 [[2L; 1L; 1L]; [1L; 2L]; [2L; 1L; 1L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]; [2L; 1L; 1L]] (6L) [(4L, 2L)]
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 [[1L]; [1L]; [1L]] (9L) []
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 [] (79L) []
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 [[1L]; [2L; 1L; 3L]; [1L; 3L; 2L; 1L]; [2L; 1L; 1L]; [1L]] ((-96L)) []
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 [[(-59L)]] (1L) []
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 [] ((-58L)) []
    printfn "ok 196 HEP_OK_TOKEN"
    check 198 [[1L]; [1L]; []; [1L]] ((-1L)) []
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 [[(-59L); 0L]; [(-59L); 0L]; [(-59L); 0L]] (80L) []
    printfn "ok 199 HEP_OK_TOKEN"
    check 200 [[2L]; [1L]; [11L; 1L]; [1L]; [2L]] (2L) [(0L, 0L); (4L, 0L)]
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 [[2L; 1L]; [4L; 3L; 3L; 2L; 5L]; [1L; 2L; 2L]; [2L; 1L]; [4L; 3L; 3L; 2L; 5L]; [2L; 1L; 6L]; [2L; 1L]; [2L; 1L]] (7L) []
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 [[1L]; [1L]; [1L; 1L]; [1L; 2L]; [1L; 1L]] (2L) [(3L, 1L)]
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 [[2L; 1L]; [1L; 2L; 2L]; [2L; 1L]; [4L; 3L; 3L; 2L; 5L]; [2L; 1L; 6L]; [4L; 3L; 3L; 2L; 5L]; [2L; 1L]; [2L; 1L]] (7L) []
    printfn "ok 203 HEP_OK_TOKEN"
    check 206 [[2L; 1L]; [1L; 2L; 2L; 2L]; [2L; 1L]; [4L; 3L; 2L; 5L]; [2L; 1L; 6L]; [2L; 1L]; [1L; 2L; 2L; 2L]; [2L; 1L]] (7L) []
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 [[1L]; [0L]; [1L]; [0L]; [1L]] (2L) []
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 [[1L]; [1L]; [1L; 1L]; [79L; 2L]; [1L; 1L]] (3L) []
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 [[0L]; []; []; []; []] ((-32L)) []
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 [[1L]; [1L]; [1L]; [1L]] (81L) []
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 [[1L; 0L]; [1L; 0L]; [1L; 0L]; [1L; 0L]] (81L) []
    printfn "ok 211 HEP_OK_TOKEN"
    ()

[<EntryPoint>]
let main _ =
    chunk0000 ()
    chunk0001 ()
    chunk0002 ()
    chunk0003 ()
    printfn "OK"
    0
