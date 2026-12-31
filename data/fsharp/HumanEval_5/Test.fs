module Test

open System
open Solution

let check (c: int) (numbers: int64 list) (delimiter: int64) (expected: int64 list) : unit =
    let result = intersperse delimiter numbers
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected

let chunk0000 () =
    check 0 [] (7L) []
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 [5L; 6L; 3L; 2L] (8L) [5L; 8L; 6L; 8L; 3L; 8L; 2L]
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 [2L; 2L; 2L] (2L) [2L; 2L; 2L; 2L; 2L]
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 [1L; 2L; 3L] (0L) [1L; 0L; 2L; 0L; 3L]
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 [2L; 4L; 6L; 8L] (1L) [2L; 1L; 4L; 1L; 6L; 1L; 8L]
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 [9L; 9L; 9L; 9L; 9L; 9L] (7L) [9L; 7L; 9L; 7L; 9L; 7L; 9L; 7L; 9L; 7L; 9L]
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 [10L] (5L) [10L]
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 [5L; 7L] (2L) [5L; 2L; 7L]
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 [1L; 3L; 5L; 7L] (4L) [1L; 4L; 3L; 4L; 5L; 4L; 7L]
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 [2L; 3L] (1L) [2L; 1L; 3L]
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 [5L; 10L; 15L] (0L) [5L; 0L; 10L; 0L; 15L]
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 [0L; 0L; 0L] (7L) [0L; 7L; 0L; 7L; 0L]
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 [1L; 9L; 5L; 6L] (3L) [1L; 3L; 9L; 3L; 5L; 3L; 6L]
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 [2L; 3L] (0L) [2L; 0L; 3L]
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 [0L; 0L; 0L] (8L) [0L; 8L; 0L; 8L; 0L]
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 [1L; 2L; 3L; 2L] (0L) [1L; 0L; 2L; 0L; 3L; 0L; 2L]
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 [7L] (2L) [7L]
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 [3L] (1L) [3L]
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 [5L; 7L] (3L) [5L; 3L; 7L]
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 [5L; 7L] (5L) [5L; 5L; 7L]
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 [] (2L) []
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 [9L; 9L; 9L; 9L; 9L; 9L; 9L] (7L) [9L; 7L; 9L; 7L; 9L; 7L; 9L; 7L; 9L; 7L; 9L; 7L; 9L]
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 [5L; 7L] (15L) [5L; 15L; 7L]
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 [3L] (0L) [3L]
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 [1L; 9L; 5L; 6L; 5L] (3L) [1L; 3L; 9L; 3L; 5L; 3L; 6L; 3L; 5L]
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 [2L; 2L] (1L) [2L; 1L; 2L]
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 [0L; 0L; 0L; (-1L)] (7L) [0L; 7L; 0L; 7L; 0L; 7L; (-1L)]
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 [7L; 9L] (15L) [7L; 15L; 9L]
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 [2L; 3L; 2L; (-46L)] (0L) [2L; 0L; 3L; 0L; 2L; 0L; (-46L)]
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 [] (1L) []
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 [3L] (7L) [3L]
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 [1L; 1L; 1L; 1L; 1L; 1L] (0L) [1L; 0L; 1L; 0L; 1L; 0L; 1L; 0L; 1L; 0L; 1L]
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 [(-2L); 5L; 10L; (-5L); 2L] ((-8L)) [(-2L); (-8L); 5L; (-8L); 10L; (-8L); (-5L); (-8L); 2L]
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 [3L; 6L; 2L; 5L; 1L; 9L] (0L) [3L; 0L; 6L; 0L; 2L; 0L; 5L; 0L; 1L; 0L; 9L]
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 [7L; 3L; 6L; 8L; 4L; 2L; 1L] ((-1L)) [7L; (-1L); 3L; (-1L); 6L; (-1L); 8L; (-1L); 4L; (-1L); 2L; (-1L); 1L]
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 [4L; 1L; 2L; 3L] (4L) [4L; 4L; 1L; 4L; 2L; 4L; 3L]
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 [1L; 2L; 3L; 4L] (4L) [1L; 4L; 2L; 4L; 3L; 4L; 4L]
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 [4L] (4L) [4L]
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 [(-1L); (-2L); (-3L)] ((-4L)) [(-1L); (-4L); (-2L); (-4L); (-3L)]
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 [1L; 2L; 3L; 4L] (10000L) [1L; 10000L; 2L; 10000L; 3L; 10000L; 4L]
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 [] (8L) []
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 [3L; 4L] (10000L) [3L; 10000L; 4L]
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 [3L; 4L] ((-8L)) [3L; (-8L); 4L]
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 [3L; 6L; 2L; 5L; 1L; 9L] (1L) [3L; 1L; 6L; 1L; 2L; 1L; 5L; 1L; 1L; 1L; 9L]
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 [(-2L); 5L; 10L; (-5L); 2L] ((-7L)) [(-2L); (-7L); 5L; (-7L); 10L; (-7L); (-5L); (-7L); 2L]
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 [3L; 6L; 2L; 3L; 5L; 1L] ((-1L)) [3L; (-1L); 6L; (-1L); 2L; (-1L); 3L; (-1L); 5L; (-1L); 1L]
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 [1L; 1L; 1L; 1L; 1L; 1L] ((-5L)) [1L; (-5L); 1L; (-5L); 1L; (-5L); 1L; (-5L); 1L; (-5L); 1L]
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 [4L] ((-5L)) [4L]
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 [1L; 3L; 4L] (10000L) [1L; 10000L; 3L; 10000L; 4L]
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 [2L; 3L; 4L] (10000L) [2L; 10000L; 3L; 10000L; 4L]
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 [(-2L); 3L; 4L] ((-8L)) [(-2L); (-8L); 3L; (-8L); 4L]
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 [(-2L); 5L; 10L; (-5L); 2L; 5L] (5L) [(-2L); 5L; 5L; 5L; 10L; 5L; (-5L); 5L; 2L; 5L; 5L]
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 [4L; 4L] ((-5L)) [4L; (-5L); 4L]
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 [1L; 3L; 4L; 1L] (6L) [1L; 6L; 3L; 6L; 4L; 6L; 1L]
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 [1L; 2L; 3L; 4L] (6L) [1L; 6L; 2L; 6L; 3L; 6L; 4L]
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 [3L; 6L; 5L; 1L; 9L] (0L) [3L; 0L; 6L; 0L; 5L; 0L; 1L; 0L; 9L]
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 [(-2L); 2L; 5L; 10L; (-5L); 2L] ((-7L)) [(-2L); (-7L); 2L; (-7L); 5L; (-7L); 10L; (-7L); (-5L); (-7L); 2L]
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 [7L; 1L; 1L; 1L; 1L; 1L; 1L] ((-5L)) [7L; (-5L); 1L; (-5L); 1L; (-5L); 1L; (-5L); 1L; (-5L); 1L; (-5L); 1L]
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 [3L; 7L; 5L; 1L; 9L] (9L) [3L; 9L; 7L; 9L; 5L; 9L; 1L; 9L; 9L]
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 [1L; 2L; 3L; 4L] (9L) [1L; 9L; 2L; 9L; 3L; 9L; 4L]
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 [3L; 2L; 4L] ((-8L)) [3L; (-8L); 2L; (-8L); 4L]
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 [2L; 3L; 4L] (5L) [2L; 5L; 3L; 5L; 4L]
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 [7L; 1L; 1L; 1L; 1L; 1L] ((-5L)) [7L; (-5L); 1L; (-5L); 1L; (-5L); 1L; (-5L); 1L; (-5L); 1L]
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 [3L; 7L; 5L; 6L; 1L; 9L] (9L) [3L; 9L; 7L; 9L; 5L; 9L; 6L; 9L; 1L; 9L; 9L]
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 [2L; 3L; 4L] (10001L) [2L; 10001L; 3L; 10001L; 4L]
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 [(-2L); 2L; 4L; 4L] ((-8L)) [(-2L); (-8L); 2L; (-8L); 4L; (-8L); 4L]
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 [4L; 4L] ((-4L)) [4L; (-4L); 4L]
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 [7L; 1L; 1L; 1L; 1L; 1L; 1L] ((-3L)) [7L; (-3L); 1L; (-3L); 1L; (-3L); 1L; (-3L); 1L; (-3L); 1L; (-3L); 1L]
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 [3L; 3L; 4L] (5L) [3L; 5L; 3L; 5L; 4L]
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 [3L; 7L; 2L; 1L; 9L] (1L) [3L; 1L; 7L; 1L; 2L; 1L; 1L; 1L; 9L]
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 [6L; 3L; 7L; 5L; 1L; 9L; 3L] (7L) [6L; 7L; 3L; 7L; 7L; 7L; 5L; 7L; 1L; 7L; 9L; 7L; 3L]
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 [1L; 2L; 3L; 4L] (9999L) [1L; 9999L; 2L; 9999L; 3L; 9999L; 4L]
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 [3L; 7L; 5L; 7L; 9L] (9L) [3L; 9L; 7L; 9L; 5L; 9L; 7L; 9L; 9L]
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 [6L; 3L; 7L; 7L; 1L; 9L; 3L] (7L) [6L; 7L; 3L; 7L; 7L; 7L; 7L; 7L; 1L; 7L; 9L; 7L; 3L]
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 [] ((-5L)) []
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 [1L; 1L; 1L; 1L; 1L; 1L; 1L] (10000L) [1L; 10000L; 1L; 10000L; 1L; 10000L; 1L; 10000L; 1L; 10000L; 1L; 10000L; 1L]
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 [3L; (-4L); 6L; 5L; 1L; 9L] (1L) [3L; 1L; (-4L); 1L; 6L; 1L; 5L; 1L; 1L; 1L; 9L]
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 [7L; 3L; 6L; 8L; 4L; 2L; 1L] (10L) [7L; 10L; 3L; 10L; 6L; 10L; 8L; 10L; 4L; 10L; 2L; 10L; 1L]
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 [(-2L); 7L; 2L; 1L; 9L] (2L) [(-2L); 2L; 7L; 2L; 2L; 2L; 1L; 2L; 9L]
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 [5L; 15L; 63L; 2L; (-2L); 5L; 9L; 100L; 5L; (-9L)] (8L) [5L; 8L; 15L; 8L; 63L; 8L; 2L; 8L; (-2L); 8L; 5L; 8L; 9L; 8L; 100L; 8L; 5L; 8L; (-9L)]
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 [1L; 2L; 4L; 4L] (6L) [1L; 6L; 2L; 6L; 4L; 6L; 4L]
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 [3L; 4L] ((-5L)) [3L; (-5L); 4L]
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 [3L; 6L; 5L; 1L; 9L; 6L; 1L] (0L) [3L; 0L; 6L; 0L; 5L; 0L; 1L; 0L; 9L; 0L; 6L; 0L; 1L]
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 [7L; 1L; 1L; 1L; 1L; 1L; 7L] ((-5L)) [7L; (-5L); 1L; (-5L); 1L; (-5L); 1L; (-5L); 1L; (-5L); 1L; (-5L); 7L]
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 [1L; 1L; 1L; 1L; 1L; 1L] ((-6L)) [1L; (-6L); 1L; (-6L); 1L; (-6L); 1L; (-6L); 1L; (-6L); 1L]
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 [7L; 1L; 1L; 1L; 1L; 1L; 1L] ((-4L)) [7L; (-4L); 1L; (-4L); 1L; (-4L); 1L; (-4L); 1L; (-4L); 1L; (-4L); 1L]
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 [(-2L); 7L; 2L; 1L; (-1L)] (2L) [(-2L); 2L; 7L; 2L; 2L; 2L; 1L; 2L; (-1L)]
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 [3L; 6L; 5L; 1L; 9L; 6L; 1L] (10001L) [3L; 10001L; 6L; 10001L; 5L; 10001L; 1L; 10001L; 9L; 10001L; 6L; 10001L; 1L]
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 [(-4L); (-4L); 6L; 5L; 1L; 9L] (1L) [(-4L); 1L; (-4L); 1L; 6L; 1L; 5L; 1L; 1L; 1L; 9L]
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 [(-6L); 4L] (4L) [(-6L); 4L; 4L]
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 [(-4L); (-4L); 6L; 5L; 1L; 9L] (2L) [(-4L); 2L; (-4L); 2L; 6L; 2L; 5L; 2L; 1L; 2L; 9L]
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 [3L; 63L; 3L] (10000L) [3L; 10000L; 63L; 10000L; 3L]
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 [3L; 63L; 3L; 3L] (10000L) [3L; 10000L; 63L; 10000L; 3L; 10000L; 3L]
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 [4L] (63L) [4L]
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 [3L; 6L; 5L; 1L; 9L; 1L] (0L) [3L; 0L; 6L; 0L; 5L; 0L; 1L; 0L; 9L; 0L; 1L]
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 [4L; 1L; 2L; 3L; 2L] (2L) [4L; 2L; 1L; 2L; 2L; 2L; 3L; 2L; 2L]
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 [(-2L); 2L; 4L; 4L] ((-7L)) [(-2L); (-7L); 2L; (-7L); 4L; (-7L); 4L]
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 [7L; 3L; 6L; 8L; 4L; 2L; 2L] (10L) [7L; 10L; 3L; 10L; 6L; 10L; 8L; 10L; 4L; 10L; 2L; 10L; 2L]
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 [5L; 15L; 63L; 2L; (-2L); 5L; 9L; 100L; 5L; (-9L); 100L] (8L) [5L; 8L; 15L; 8L; 63L; 8L; 2L; 8L; (-2L); 8L; 5L; 8L; 9L; 8L; 100L; 8L; 5L; 8L; (-9L); 8L; 100L]
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 [15L; 63L; 2L; (-2L); 5L; (-93L); 100L; 5L; (-9L)] (9L) [15L; 9L; 63L; 9L; 2L; 9L; (-2L); 9L; 5L; 9L; (-93L); 9L; 100L; 9L; 5L; 9L; (-9L)]
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 [7L; 1L; 1L; 1L; 1L; 2L] ((-4L)) [7L; (-4L); 1L; (-4L); 1L; (-4L); 1L; (-4L); 1L; (-4L); 2L]
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 [4L; 4L; 4L] ((-5L)) [4L; (-5L); 4L; (-5L); 4L]
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 [] (4L) []
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 [4L] (8L) [4L]
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 [9L; 3L] (6L) [9L; 6L; 3L]
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 [5L; 5L] (5L) [5L; 5L; 5L]
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 [1L; 1L; 2L; 2L; 3L; 3L] (4L) [1L; 4L; 1L; 4L; 2L; 4L; 2L; 4L; 3L; 4L; 3L]
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 [2L; 3L; 3L; 2L] (3L) [2L; 3L; 3L; 3L; 3L; 3L; 2L]
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 [] (0L) []
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 [5L] (2L) [5L]
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 [2L; 3L; 4L] (1L) [2L; 1L; 3L; 1L; 4L]
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 [5L; 6L; 7L; 8L] (5L) [5L; 5L; 6L; 5L; 7L; 5L; 8L]
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 [1L; 2L; 4L; 4L] (3L) [1L; 3L; 2L; 3L; 4L; 3L; 4L]
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 [1L; 2L; 3L; 4L; 1L] (0L) [1L; 0L; 2L; 0L; 3L; 0L; 4L; 0L; 1L]
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 [1L; 2L; 4L; 4L] (2L) [1L; 2L; 2L; 2L; 4L; 2L; 4L]
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 [7L; 3L; 6L; 8L; 4L; 2L; 1L; 3L] ((-1L)) [7L; (-1L); 3L; (-1L); 6L; (-1L); 8L; (-1L); 4L; (-1L); 2L; (-1L); 1L; (-1L); 3L]
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 [4L; 1L; 1L; 2L; 3L] (4L) [4L; 4L; 1L; 4L; 1L; 4L; 2L; 4L; 3L]
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 [3L; 6L; 2L; 5L; 1L] (0L) [3L; 0L; 6L; 0L; 2L; 0L; 5L; 0L; 1L]
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 [(-1L); 1L; (-2L); (-3L)] ((-3L)) [(-1L); (-3L); 1L; (-3L); (-2L); (-3L); (-3L)]
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 [1L; 2L; 3L] (4L) [1L; 4L; 2L; 4L; 3L]
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 [4L; 1L; 2L; 3L; 3L] (7L) [4L; 7L; 1L; 7L; 2L; 7L; 3L; 7L; 3L]
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 [10L; (-2L); 5L; 10L; (-5L); 2L; 10L] ((-8L)) [10L; (-8L); (-2L); (-8L); 5L; (-8L); 10L; (-8L); (-5L); (-8L); 2L; (-8L); 10L]
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 [1L; 1L; 1L; 1L; 1L] (0L) [1L; 0L; 1L; 0L; 1L; 0L; 1L; 0L; 1L]
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 [4L; 4L] (4L) [4L; 4L; 4L]
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 [4L; 1L; 2L; 3L] (6L) [4L; 6L; 1L; 6L; 2L; 6L; 3L]
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 [1L; 1L; 4L; 4L] ((-2L)) [1L; (-2L); 1L; (-2L); 4L; (-2L); 4L]
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 [4L; 1L; 2L; 3L; 3L; 4L] (3L) [4L; 3L; 1L; 3L; 2L; 3L; 3L; 3L; 3L; 3L; 4L]
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 [(-1L); (-2L); (-3L)] (2L) [(-1L); 2L; (-2L); 2L; (-3L)]
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 [4L; 1L; 2L; 3L; 3L; 4L] (10000L) [4L; 10000L; 1L; 10000L; 2L; 10000L; 3L; 10000L; 3L; 10000L; 4L]
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 [3L; 1L; 2L; 3L; 4L] (10000L) [3L; 10000L; 1L; 10000L; 2L; 10000L; 3L; 10000L; 4L]
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 [3L; 4L; 4L; 4L] (3L) [3L; 3L; 4L; 3L; 4L; 3L; 4L]
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 [(-1L); (-2L); (-3L); (-3L)] (2L) [(-1L); 2L; (-2L); 2L; (-3L); 2L; (-3L)]
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 [3L; 2L; 3L; 4L] (10000L) [3L; 10000L; 2L; 10000L; 3L; 10000L; 4L]
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 [(-48L); 4L; 1L; 2L; 3L] (3L) [(-48L); 3L; 4L; 3L; 1L; 3L; 2L; 3L; 3L]
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 [3L; (-8L); 3L; 4L] ((-48L)) [3L; (-48L); (-8L); (-48L); 3L; (-48L); 4L]
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 [4L; 1L; 2L; 3L; 3L; (-5L)] (10000L) [4L; 10000L; 1L; 10000L; 2L; 10000L; 3L; 10000L; 3L; 10000L; (-5L)]
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 [(-22L); 1L; 2L; 18L] (5L) [(-22L); 5L; 1L; 5L; 2L; 5L; 18L]
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 [7L; 3L; 6L; 8L; 4L; 2L; 1L; 3L; 4L] ((-1L)) [7L; (-1L); 3L; (-1L); 6L; (-1L); 8L; (-1L); 4L; (-1L); 2L; (-1L); 1L; (-1L); 3L; (-1L); 4L]
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 [1L; 2L; 4L] ((-1L)) [1L; (-1L); 2L; (-1L); 4L]
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 [4L] (9L) [4L]
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 [1L; 2L; 4L; 4L; 1L] (2L) [1L; 2L; 2L; 2L; 4L; 2L; 4L; 2L; 1L]
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 [1L; 2L; 4L] (0L) [1L; 0L; 2L; 0L; 4L]
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 [4L; 4L; 4L] (4L) [4L; 4L; 4L; 4L; 4L]
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 [1L; 2L] (0L) [1L; 0L; 2L]
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 [1L; 1L; 2L; 3L] (0L) [1L; 0L; 1L; 0L; 2L; 0L; 3L]
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 [3L; (-8L); 4L; 4L] ((-48L)) [3L; (-48L); (-8L); (-48L); 4L; (-48L); 4L]
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 [2L; 3L; 4L] (4L) [2L; 4L; 3L; 4L; 4L]
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 [3L; 2L; 3L; 4L; 3L] (19L) [3L; 19L; 2L; 19L; 3L; 19L; 4L; 19L; 3L]
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 [10L; (-2L); 5L; 10L; (-5L); 2L; 10L] ((-9L)) [10L; (-9L); (-2L); (-9L); 5L; (-9L); 10L; (-9L); (-5L); (-9L); 2L; (-9L); 10L]
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 [(-1L); 1L; (-2L); (-2L); (-3L)] (10000L) [(-1L); 10000L; 1L; 10000L; (-2L); 10000L; (-2L); 10000L; (-3L)]
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 [(-22L); 1L; 2L; 18L; 1L] (5L) [(-22L); 5L; 1L; 5L; 2L; 5L; 18L; 5L; 1L]
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 [3L; (-8L); 3L; 4L; (-8L)] ((-48L)) [3L; (-48L); (-8L); (-48L); 3L; (-48L); 4L; (-48L); (-8L)]
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 [(-22L); 1L; 2L; (-52L)] (5L) [(-22L); 5L; 1L; 5L; 2L; 5L; (-52L)]
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 [1L; 2L; 4L; 4L] (0L) [1L; 0L; 2L; 0L; 4L; 0L; 4L]
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 [1L; 2L; (-9L); 4L; 4L] (0L) [1L; 0L; 2L; 0L; (-9L); 0L; 4L; 0L; 4L]
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 [1L; 1L; 1L; 2L; 1L] (0L) [1L; 0L; 1L; 0L; 1L; 0L; 2L; 0L; 1L]
    printfn "ok 155 HEP_OK_TOKEN"
    ()

[<EntryPoint>]
let main _ =
    chunk0000 ()
    chunk0001 ()
    chunk0002 ()
    chunk0003 ()
    printfn "OK"
    0
