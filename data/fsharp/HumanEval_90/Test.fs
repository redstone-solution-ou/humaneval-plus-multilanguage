module Test

open System
open Solution

let check (c: int) (lst: int64 list) (expected: int64 option) : unit =
    let result = nextSmallest lst
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected

let chunk0000 () =
    check 0 [1L; 2L; 3L; 4L; 5L] ((Some 2L))
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 [5L; 1L; 4L; 3L; 2L] ((Some 2L))
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 [] (None)
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 [1L; 1L] (None)
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 [1L; 1L; 1L; 1L; 0L] ((Some 1L))
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 [(-35L); 34L; 12L; (-45L)] ((Some (-35L)))
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 [1L; 2L; 3L; 4L; 5L; 6L] ((Some 2L))
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 [10L; 8L; 14L; 9L; 7L; 15L] ((Some 8L))
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 [(-5L); (-3L); (-2L); (-8L); (-1L)] ((Some (-5L)))
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 [2L; 2L; 2L; 2L; 2L; 2L; 3L; 3L; 3L; 3L] ((Some 3L))
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 [4L; 4L; 4L; 4L; 4L; 4L; 4L] (None)
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 [2L; 2L; 2L; 3L; 3L; 3L] ((Some 3L))
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 [5L; 5L; 5L; 5L; 1L] ((Some 5L))
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 [7L; 6L; 5L; 4L] ((Some 5L))
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 [0L; 0L; 0L; 0L; 1L; 1L; 1L] ((Some 1L))
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 [1L; 4L; 2L; 6L; 9L; 0L; (-1L); (-5L)] ((Some (-1L)))
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 [4L; 15L; 4L; 4L; 3L; 4L; 4L; 4L] ((Some 4L))
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 [7L; 5L; 4L; 5L] ((Some 5L))
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 [7L; 6L; 5L; 4L; 4L] ((Some 5L))
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 [2L; 2L; 2L; 2L; 2L; 2L; 3L; 3L; 3L; 3L; 2L] ((Some 3L))
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 [1L; 4L; 2L; 6L; 9L; 0L; (-1L); (-5L); 1L] ((Some (-1L)))
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 [5L; 5L; 5L; (-5L); 5L; 1L] ((Some 1L))
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 [4L; 4L; 4L; 4L; 4L; 4L; 4L; 4L] (None)
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 [2L; 2L; 1L; 2L; 2L; 10L; 2L; 3L; 3L; 3L; 3L] ((Some 2L))
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 [4L; 4L; 4L; 5L; 4L; 4L; 4L] ((Some 5L))
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 [1L; 4L; 10L; 6L; 9L; 0L; (-1L); (-5L); 1L; (-1L)] ((Some (-1L)))
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 [1L; 4L; 2L; 6L; 9L; 0L; (-1L); (-5L); (-5L)] ((Some (-1L)))
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 [4L; 15L; 4L; 4L; 3L; 4L; 4L; 4L; 4L] ((Some 4L))
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 [5L; 5L; 2L; 5L; 5L; 1L; 5L; 5L] ((Some 2L))
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 [6L; 5L; 5L; 5L; 1L] ((Some 5L))
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 [5L; 5L; 5L; (-5L); 5L; 1L; 1L] ((Some 1L))
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 [5L; 2L; 5L; 2L; 5L; 5L; 5L; 1L; 5L; 5L] ((Some 2L))
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 [(-5L); 5L; 5L; 5L; (-5L); 5L; 1L] ((Some 1L))
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 [9L; 2L; 2L; 2L; 3L; 3L; 3L] ((Some 3L))
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 [7L; (-2L); 10L; 4L] ((Some 4L))
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 [10L; 8L; 14L; 9L; 15L] ((Some 9L))
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 [13L; 10L; 8L; 14L; 9L; 7L] ((Some 8L))
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 [3L; 1L; 4L; 2L; 6L; 9L; 0L; (-1L); (-5L); (-1L)] ((Some (-1L)))
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 [2L; 2L; 2L; 2L; 2L; 2L; 3L; 3L; 3L; 3L; 2L; 2L] ((Some 3L))
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 [7L; 6L; 5L; 4L; 8L; 4L] ((Some 5L))
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 [2L; 2L; 2L; 2L; 1L; 1L; 3L; 3L; 3L; 3L; 2L; 2L] ((Some 2L))
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 [5L; 2L; 5L; 5L; 14L; 5L; 5L] ((Some 5L))
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 [10L; 8L; 14L; 7L; 9L; 7L; 15L] ((Some 8L))
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 [2L; 2L; 2L; 2L; 3L; 1L; 1L; 3L; 3L; 3L; 3L; 2L; 2L; 2L] ((Some 2L))
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 [7L; 15L; 4L; 4L; 3L; 4L; 4L; 4L; 4L] ((Some 4L))
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 [2L; 6L; 9L; 0L; (-1L); (-5L); (-5L)] ((Some (-1L)))
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 [2L; 2L; 2L; 2L; 3L; 1L; 1L; 3L; 3L; 3L; 3L; 2L; 2L; 2L; 1L] ((Some 2L))
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 [5L; 2L; 5L; 2L; 5L; 5L; 10L; 5L; 1L; 5L; 5L] ((Some 2L))
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 [4L; 4L; 4L; 4L; 5L; 4L] ((Some 5L))
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 [6L; 6L; 5L; 5L; 5L; 1L] ((Some 5L))
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 [8L; 14L; 7L; 9L; 7L; 15L] ((Some 8L))
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 [2L; 2L; 2L; 2L; 2L; 2L; 3L; 3L; 3L; 3L; 2L; 3L] ((Some 3L))
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 [4L; 4L; 4L; 4L; 4L; 5L; 4L; 4L] ((Some 5L))
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 [10L; 8L; 14L; 7L; 9L; 7L; 7L] ((Some 8L))
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 [7L; 15L; 4L; 4L; 3L; 4L; 4L; 4L; 4L; 3L; 15L] ((Some 4L))
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 [10L; 8L; 14L; 9L; 14L] ((Some 9L))
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 [4L; 4L; 15L; 4L; 4L; 5L; 4L] ((Some 5L))
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 [4L; 4L; 5L; 10L; 4L; 4L; 10L] ((Some 5L))
    printfn "ok 57 HEP_OK_TOKEN"
    check 59 [8L; 14L; 7L; 9L; 7L; 15L; 7L] ((Some 8L))
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 [6L; 5L; 5L] ((Some 6L))
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 [1L; 4L; 2L; 6L; 9L; 0L; (-1L); (-5L); 9L] ((Some (-1L)))
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 [10L; 8L; 14L; 9L; 7L; 10L; 15L] ((Some 8L))
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 [4L; 4L; 15L; 4L; 4L; 5L; 4L; 4L] ((Some 5L))
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 [5L; 5L; 5L; 5L; (-5L); 5L; 1L] ((Some 1L))
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 [2L; 2L; 2L; 2L; 2L; 2L; 3L; 4L; 3L; 3L; 3L] ((Some 3L))
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 [10L; 8L; 14L; 9L; 7L; 15L; 9L] ((Some 8L))
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 [15L; 4L; 4L; 3L; 4L; 4L; 4L] ((Some 4L))
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 [2L; 2L; 2L; 2L; 3L; 2L; 1L; 3L; 3L; 3L; 3L; 2L; 2L; 2L; 1L] ((Some 2L))
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 [1L; 4L; 2L; 6L; (-6L); 9L; (-5L); 9L; 9L] ((Some (-5L)))
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 [7L; 15L; 4L; 3L; 4L; 4L; 4L; 4L; 3L; 15L] ((Some 4L))
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 [7L; 6L; 5L; 4L; 4L; 7L] ((Some 5L))
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 [7L; 6L; 5L; 3L; 4L; 7L] ((Some 4L))
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 [1L; 4L; 2L; 9L; 0L; (-1L); (-5L); (-5L)] ((Some (-1L)))
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 [8L; 14L; 7L; 7L; 15L; 7L] ((Some 8L))
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 [7L; 15L; 4L; 4L; 4L; 4L; 4L; 3L; 15L] ((Some 4L))
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 [1L; 4L; 2L; 8L; 6L; 9L; 0L; (-1L); (-5L)] ((Some (-1L)))
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 [(-5L); 5L; (-2L); (-8L); (-1L)] ((Some (-5L)))
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 [10L; 8L; 14L; 8L; 7L; 7L; 9L; 7L; 7L] ((Some 8L))
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 [8L; 14L; 9L; 7L; 15L; (-8L)] ((Some 7L))
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 [5L; 6L; 9L; 0L; (-1L); (-8L); (-5L); (-5L)] ((Some (-5L)))
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 [7L; 6L; 4L; 4L] ((Some 6L))
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 [7L; 6L; 5L; 3L; 4L; 7L; 4L] ((Some 4L))
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 [8L; 10L; 8L; 14L; 8L; 9L; 7L; 15L; 9L] ((Some 8L))
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 [1L; 4L; 2L; 2L; 6L; 9L; 0L; (-1L); (-5L); (-5L); (-5L)] ((Some (-1L)))
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 [4L; 4L; (-1L); 4L; 4L; 5L; 4L; 4L] ((Some 4L))
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 [3L; 1L; 4L; 2L; 6L; 0L; (-1L); (-5L); (-1L)] ((Some (-1L)))
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 [2L; 2L; 2L; 3L; 3L; 2L; 3L; 3L; 3L; 3L] ((Some 3L))
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 [6L; 5L; 5L; 5L; 1L; 5L] ((Some 5L))
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 [7L; 6L; 5L; 4L; 6L; 7L] ((Some 5L))
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 [8L; 14L; (-78L); 7L; 9L; 7L; 15L; 7L] ((Some 7L))
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 [2L; 3L; 2L; 1L; 2L; 2L; 10L; 2L; 3L; 3L; 3L; 3L] ((Some 2L))
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 [1L; 4L; 2L; 6L; 9L; 0L; (-1L); (-5L); 1L; 6L] ((Some (-1L)))
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 [10L; 8L; 14L; 10L; 9L; 7L; 10L; 15L; 15L] ((Some 8L))
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 [2L; 6L; 10L; 0L; (-1L); (-5L); (-5L)] ((Some (-1L)))
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 [7L; 6L; 5L; 3L; 7L] ((Some 5L))
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 [8L; 10L; 8L; 14L; 9L; 7L; 15L] ((Some 8L))
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 [(-5L); (-5L); (-3L); (-8L); (-1L)] ((Some (-5L)))
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 [4L; 4L; (-1L); 4L; 5L; 5L; 4L; 4L] ((Some 4L))
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 [(-8L); 14L; 6L; 5L; 3L; 4L; 7L] ((Some 3L))
    printfn "ok 99 HEP_OK_TOKEN"
    check 100 [10L; 14L; 7L; 5L; 10L; 7L; 9L; 7L; 7L] ((Some 7L))
    printfn "ok 100 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 101 [8L; 14L; (-78L); 7L; 9L; 7L; 15L; 7L; 7L] ((Some 7L))
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 [1L; 2L; (-3L); (-4L); 5L] ((Some (-3L)))
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 [1L; 1L; 1L; 0L; (-1L); (-2L); 2L; 3L] ((Some (-1L)))
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 [11L; 15L; 13L; 16L; 12L; 14L; 15L] ((Some 12L))
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 [5L; 3L; 7L; 8L; 2L; 1L; 9L; (-1L); (-10L); 0L] ((Some (-1L)))
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-110L)] ((Some (-100L)))
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L); (-10L)] ((Some (-9L)))
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 [1L; 5L; 7L; 9L; 11L; 13L; 15L; 17L; 19L; 21L; 23L] ((Some 5L))
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 [23L; 21L; 19L; 17L; 15L; 13L; 11L; 9L; 7L; 5L; 1L] ((Some 5L))
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L] ((Some (-1L)))
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L)] ((Some (-8L)))
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 [11L; 15L; 13L; 16L; 12L; 10L; 14L; 15L] ((Some 11L))
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 [5L; 3L; 7L; 8L; (-80L); 1L; 9L; (-1L); (-10L); 0L] ((Some (-10L)))
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 [1L; 1L; 1L; 0L; (-1L); (-2L); 16L; 2L; 3L] ((Some (-1L)))
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 [1L; 2L; (-4L)] ((Some 1L))
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 [(-10L); (-20L); (-30L); (-50L); (-61L); (-70L); (-80L); (-90L); (-100L); (-110L)] ((Some (-100L)))
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); 15L; (-110L); (-30L); (-90L)] ((Some (-100L)))
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 [1L; 5L; 7L; 9L; 11L; 13L; 22L; 15L; 17L; 19L; 21L; 23L] ((Some 5L))
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 [23L; 15L; 13L; 11L; 9L; 7L; 5L; 1L] ((Some 5L))
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 [5L; 3L; 7L; (-80L); 1L; 9L; (-1L); (-10L); 0L] ((Some (-10L)))
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 [5L; 3L; 8L; 2L; 1L; 9L; (-1L); (-10L); 0L] ((Some (-1L)))
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 [11L; 15L; 13L; 13L; 16L; 12L; 10L; 14L; 15L] ((Some 11L))
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 [1L; 1L; 1L; (-1L); (-2L); 12L; 2L] ((Some (-1L)))
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 [(-10L); (-20L); (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-110L)] ((Some (-100L)))
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L] ((Some (-8L)))
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 [1L; 2L; 3L; 3L; 5L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L] ((Some (-8L)))
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 [11L; 15L; 13L; 16L; 12L; 14L; 15L; 15L] ((Some 12L))
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 [11L; 15L; 13L; 13L; 16L; 12L; 10L; 14L] ((Some 11L))
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 [(-10L); (-20L); (-30L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-110L)] ((Some (-100L)))
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 [1L; 1L; 2L; 1L; 0L; (-1L); (-2L); (-2L); 16L; 2L; 3L] ((Some (-1L)))
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 [(-10L); (-20L); (-30L); (-30L); (-61L); (-70L); (-80L); (-90L); (-100L); 7L; (-110L)] ((Some (-100L)))
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 [1L; 2L; 3L; 3L; 5L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L; 3L] ((Some (-8L)))
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 [11L; 15L; 13L; 16L; 12L; 14L; 15L; 15L; 15L] ((Some 12L))
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 [1L; 2L; 3L; 3L; 5L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-6L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L] ((Some (-8L)))
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 [1L; 1L; 74L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L] ((Some (-1L)))
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 [5L; 3L; 8L; 2L; 1L; 9L; (-10L); 0L] ((Some 0L))
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 [1L; 5L; 7L; 9L; 11L; 13L; 22L; 15L; 17L; 19L; 21L; 12L; 23L; 13L] ((Some 5L))
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 [5L; 3L; 7L; 8L; 8L; (-6L); 1L; 9L; (-1L); (-10L); 0L; (-10L); (-80L)] ((Some (-10L)))
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 [5L; 3L; 7L; 8L; 2L; 1L; 9L; (-1L); (-10L); (-2L); 0L] ((Some (-2L)))
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 [(-10L); (-20L); (-30L); (-30L); (-61L); (-69L); (-80L); (-90L); (-100L); 7L; 4L; (-110L)] ((Some (-100L)))
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 [(-10L); (-30L); (-30L); (-61L); (-69L); (-80L); (-9L); (-90L); (-100L); 7L; 4L; (-110L)] ((Some (-100L)))
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 [(-10L); (-20L); (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-110L); (-10L)] ((Some (-100L)))
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 [1L; 1L; 1L; (-1L); (-2L); 12L; 2L; 1L] ((Some (-1L)))
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 [(-90L); 11L; 13L; 16L; 12L; 14L; 15L; 15L] ((Some 11L))
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 [(-90L); 11L; 13L; 8L; 14L; 15L] ((Some 8L))
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 [11L; 15L; 13L; 16L; 12L; 10L; 14L; 15L; 15L] ((Some 11L))
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 [1L; 2L; 0L; 1L; 1L; (-1L); (-2L); 12L; 2L; 1L] ((Some (-1L)))
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 [1L; 2L; 3L; 3L; 5L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-4L); (-3L); (-4L); (-6L); (-7L); (-8L); (-10L); 2L] ((Some (-8L)))
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 [1L; 2L; 0L; 1L; 1L; (-1L); (-2L); 12L; 10L; 2L; 1L] ((Some (-1L)))
    printfn "ok 149 HEP_OK_TOKEN"
    check 150 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-80L); (-90L); (-100L); (-110L); (-50L)] ((Some (-100L)))
    printfn "ok 150 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 151 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); 2L] ((Some (-7L)))
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 [1L; 2L; (-3L); (-4L); 5L; 1L] ((Some (-3L)))
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 [(-10L); (-20L); (-50L); (-61L); (-70L); (-80L); (-90L); (-100L); (-110L)] ((Some (-100L)))
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 [(-10L); (-19L); 46L; (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-110L); (-10L)] ((Some (-100L)))
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 [15L; 13L; 16L; 12L; 14L; 15L; 15L] ((Some 13L))
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 [(-10L); (-20L); (-30L); (-30L); (-61L); (-69L); (-80L); (-90L); (-100L); 13L; 4L; (-110L)] ((Some (-100L)))
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 [11L; 15L; 13L; 13L; 16L; 12L; 10L; 1L; 14L; 15L] ((Some 10L))
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-80L); (-90L); (-100L); (-110L); (-50L); (-10L)] ((Some (-100L)))
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 [(-10L); (-20L); (-50L); (-61L); (-70L); (-80L); (-90L); (-100L); (-110L); (-20L)] ((Some (-100L)))
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 [(-90L); 11L; 13L; 20L; 12L; 14L; 15L; 15L] ((Some 11L))
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 [11L; 12L; 13L; 16L; 19L; 12L; 14L; 15L] ((Some 12L))
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 [1L; 1L; (-1L); 1L; (-1L); (-2L); 12L; 2L; 1L; (-2L)] ((Some (-1L)))
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 [(-10L); 6L; (-20L); (-30L); 12L; (-61L); (-70L); (-80L); (-90L); (-100L); (-110L); (-110L)] ((Some (-100L)))
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L; 6L] ((Some (-1L)))
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 [11L; 15L; 13L; 16L; 12L; 14L; 15L; 15L; 15L; 13L] ((Some 12L))
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 [11L; 15L; 13L; (-9L); 12L; 14L; 15L; 15L] ((Some 11L))
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 [1L; 2L; 3L; 3L; (-6L); 5L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L] ((Some (-8L)))
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 [(-10L); (-20L); (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-110L); (-10L); (-70L); (-60L)] ((Some (-100L)))
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 [(-90L); 11L; 13L; 20L; 12L; 14L; 15L; 15L; 15L] ((Some 11L))
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 [(-10L); (-19L); 46L; (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-90L); (-100L); (-110L); (-10L)] ((Some (-100L)))
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 [1L; 1L; 2L; 1L; 0L; (-1L); (-2L); (-2L); 16L; 2L] ((Some (-1L)))
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 [(-8L); (-20L); (-30L); (-40L); (-50L); (-60L); (-80L); (-90L); 12L; (-100L); (-9L); (-110L); (-50L); (-10L)] ((Some (-100L)))
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 [(-10L); (-20L); (-30L); (-50L); (-7L); (-61L); (-70L); (-80L); (-90L); (-100L); (-110L)] ((Some (-100L)))
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 [23L; 16L; 13L; 11L; 9L; 7L; 5L; 1L; 11L] ((Some 5L))
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 [1L; 1L; 2L; 1L; 0L; (-1L); (-70L); (-2L); 16L; 2L; 3L] ((Some (-2L)))
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 [(-10L); (-20L); (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-90L)] ((Some (-90L)))
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 [(-11L); (-20L); (-30L); (-40L); (-50L); (-60L); (-80L); (-90L); (-100L); (-110L); (-50L); (-40L)] ((Some (-100L)))
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 [1L; 1L; 1L; (-1L); 16L; 2L; 2L; 3L] ((Some 1L))
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 [1L; 5L; (-50L); 9L; 11L; 13L; 15L; 17L; 19L; 21L; 10L; 23L] ((Some 1L))
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 [(-10L); (-19L); 46L; (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); 74L; (-100L); (-110L); (-10L)] ((Some (-100L)))
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 [1L; 1L; 74L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L; 1L] ((Some (-1L)))
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 [1L; 1L; 74L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); (-60L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L] ((Some (-2L)))
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 [(-30L); 11L; 13L; 8L; 14L; 15L] ((Some 8L))
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-80L); (-90L); (-100L); (-50L)] ((Some (-90L)))
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 [(-90L); 11L; 13L; 16L; 12L; 14L; 15L; 15L; 15L] ((Some 11L))
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 [1L; 1L; 74L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); (-60L); 3L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L] ((Some (-2L)))
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 [(-10L); (-20L); (-51L); (-69L); (-30L); (-40L); (-50L); 10L; (-70L); (-80L); (-90L); (-100L); (-90L)] ((Some (-90L)))
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 [1L; 2L; 1L; 0L; (-1L); (-2L); (-2L); 16L; 2L] ((Some (-1L)))
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 [(-19L); 15L; 23L; 13L; 13L; 16L; 12L; 10L; 14L; 15L] ((Some 10L))
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 [(-90L); 11L; 13L; (-20L); 8L; 21L; 14L; 15L] ((Some (-20L)))
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 [(-10L); (-20L); (-30L); 8L; (-60L); (-80L); (-90L); (-100L); (-110L)] ((Some (-100L)))
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 [(-10L); (-20L); (-10L); 13L; 8L; (-60L); (-80L); (-90L); (-100L); (-110L)] ((Some (-100L)))
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 [17L; 11L; 15L; 13L; 13L; 17L; 16L; 12L; 10L; 14L; 15L] ((Some 11L))
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 [(-10L); (-20L); (-51L); (-69L); (-30L); (-40L); (-50L); 10L; (-70L); (-80L); (-90L); (-100L); (-90L); (-50L)] ((Some (-90L)))
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 [23L; 16L; 13L; 11L; 9L; 7L; 16L; 1L; 11L] ((Some 7L))
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 [1L; 2L; 0L; 1L; 1L; (-2L); (-1L); (-2L); 12L; 10L; 2L; 1L] ((Some (-1L)))
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 [(-90L); 11L; 13L; 20L; 12L; 14L; 15L; 15L; 15L; 14L] ((Some 11L))
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 [1L; 2L; 1L; 1L; (-1L); 12L; 10L; 2L; 1L; 1L] ((Some 1L))
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 [1L; 5L; (-50L); 9L; 11L; 13L; 15L; 17L; 19L; 21L; 10L; 23L; 11L] ((Some 1L))
    printfn "ok 199 HEP_OK_TOKEN"
    check 200 [11L; 74L; 13L; 16L; 13L; 14L; 15L; 15L; 15L; 15L] ((Some 13L))
    printfn "ok 200 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 201 [1L; 1L; 1L; 0L; (-2L); 2L; 3L] ((Some 0L))
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 [11L; 15L; 13L; 16L; 12L; 10L; 14L; 15L; 15L; 15L] ((Some 11L))
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 [(-10L); (-20L); (-51L); (-69L); (-30L); (-40L); (-50L); 10L; (-70L); (-80L); (-90L); (-100L); (-90L); (-50L); (-80L)] ((Some (-90L)))
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 [1L; 2L; 3L; 3L; 5L; (-7L); 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L; (-8L)] ((Some (-8L)))
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 [1L; 9L; 2L; 3L; 3L; 5L; (-7L); 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L; (-8L)] ((Some (-8L)))
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 [(-10L); (-20L); (-50L); (-61L); (-70L); (-80L); (-90L); (-100L); (-110L); (-20L); (-20L)] ((Some (-100L)))
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 [2L; 1L; 2L; (-3L); (-4L); 5L] ((Some (-3L)))
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 [(-90L); 11L; 13L; 16L; 15L; 12L; 14L; 15L; 15L; 15L] ((Some 11L))
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 [(-10L); (-20L); (-30L); (-50L); (-7L); (-61L); (-70L); (-90L); (-100L); (-110L)] ((Some (-100L)))
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 [1L; 1L; (-1L); 1L; (-1L); (-2L); 12L; 2L; 1L; (-2L); 1L] ((Some (-1L)))
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 [(-90L); 11L; 13L; 16L; 12L; 14L; 15L; 15L; 15L; (-90L)] ((Some 11L))
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); 2L; 2L; 3L; 3L; 4L; 5L; 5L; 5L; 7L; 7L; 8L] ((Some (-1L)))
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 [(-10L); (-20L); (-9L); (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-110L); (-10L)] ((Some (-100L)))
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 [1L; 1L; 0L; (-1L); 13L; 3L; 2L; 3L] ((Some 0L))
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 [1L; 2L; 3L; 3L; 5L; (-7L); 7L; 9L; 10L; (-2L); (-3L); (-4L); (-5L); (-8L); (-6L); (-7L); (-8L); (-10L); 2L; (-8L); 3L; 1L] ((Some (-8L)))
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-7L); (-8L); (-10L); 2L] ((Some (-8L)))
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 [(-10L); (-20L); (-30L); (-50L); (-61L); (-70L); (-80L); (-90L); (-10L); (-69L); (-110L); (-10L)] ((Some (-90L)))
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 [1L; 2L; 3L; 4L; 5L; 7L; 8L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L); (-10L)] ((Some (-9L)))
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 [(-10L); (-20L); (-50L); (-61L); (-70L); (-80L); (-100L); (-110L); (-20L)] ((Some (-100L)))
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L; 6L] ((Some (-1L)))
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 [1L; 2L; 3L; 4L; 5L; (-3L); 6L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-7L); (-8L); (-10L); 2L; (-7L)] ((Some (-8L)))
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 [11L; 15L; 13L; 16L; 12L; 14L; 15L; 15L; 16L; 15L] ((Some 12L))
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 [(-10L); (-20L); (-69L); (-60L); 19L; (-60L); (-80L); (-90L); (-100L); (-110L)] ((Some (-100L)))
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 [(-10L); (-20L); (-30L); 8L; (-60L); (-80L); (-90L); (-100L); (-110L); (-10L); (-60L)] ((Some (-100L)))
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 [(-90L); 11L; 13L; 14L; 15L; 14L] ((Some 11L))
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 [11L; 15L; 13L; 13L; 16L; 12L; 10L; 1L; (-61L); 14L; 15L] ((Some 1L))
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 [(-10L); (-20L); (-30L); (-50L); (-60L); (-80L); (-90L); (-100L); (-110L); (-50L); (-10L); (-30L)] ((Some (-100L)))
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 [11L; 15L; 12L; (-61L); 16L; 12L; 53L; 10L; 14L; 15L; 15L; 15L] ((Some 10L))
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 [11L; 12L; 13L; 16L; 19L; 12L; 14L; 15L; 15L] ((Some 12L))
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 [1L; 5L; (-50L); 9L; 11L; 13L; 15L; 17L; 19L; 21L; 10L; 23L; 11L; 13L] ((Some 1L))
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 [(-90L); 11L; 13L; 16L; 15L; 12L; 14L; 53L; 15L; 15L] ((Some 11L))
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 [5L; 3L; 7L; 8L; (-1L); 5L; (-6L); 0L; 9L; (-1L); (-10L); (-10L); (-80L)] ((Some (-10L)))
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 [(-10L); (-51L); 17L; (-40L); (-50L); (-61L); (-70L); (-80L); (-90L); (-100L); (-90L)] ((Some (-90L)))
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 [5L; 3L; 8L; 2L; 1L; 3L; 9L; (-1L); (-10L); 0L] ((Some (-1L)))
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 [11L; 12L; 13L; 16L; 19L; 12L; 14L; 15L; 15L; 16L] ((Some 12L))
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 [5L; 7L; 9L; 8L; (-80L); 1L; 9L; (-1L); (-10L); 0L] ((Some (-10L)))
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 [(-10L); (-20L); (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-2L); (-110L); (-10L); (-70L); (-60L)] ((Some (-100L)))
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 [5L; 3L; 7L; 8L; 1L; 9L; (-1L); (-10L); 0L] ((Some (-1L)))
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 [1L; 1L; 2L; (-4L)] ((Some 1L))
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L; 1L] ((Some (-1L)))
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 [5L; 3L; 8L; 8L; 1L; 9L; (-1L); (-10L); 0L] ((Some (-1L)))
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-80L); (-90L); (-100L); (-80L); (-110L); (-50L)] ((Some (-100L)))
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 [1L; 3L; 3L; 5L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-5L); (-6L); (-7L); 8L; (-8L); (-10L); 2L; 3L; (-10L)] ((Some (-8L)))
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 [(-10L); (-20L); (-30L); 8L; (-60L); (-80L); (-7L); (-90L); (-100L); (-110L); (-20L)] ((Some (-100L)))
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 [(-90L); 11L; 13L; 20L; 14L; 15L; 15L; 15L] ((Some 11L))
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 [5L; 3L; 8L; 8L; 1L; 9L; (-1L); (-10L); 0L; 9L] ((Some (-1L)))
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 [(-10L); (-20L); (-51L); (-30L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-90L)] ((Some (-90L)))
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 [11L; 15L; 13L; 16L; 12L; 15L; 14L; 15L] ((Some 12L))
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 [1L; 22L; 5L; 7L; 9L; 11L; 13L; 22L; 15L; 17L; 19L; 21L; 12L; 23L; 13L] ((Some 5L))
    printfn "ok 249 HEP_OK_TOKEN"
    check 250 [1L; 2L; 1L; 0L; (-1L); (-2L); (-2L); 17L; 2L] ((Some (-1L)))
    printfn "ok 250 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 251 [1L; 1L; 74L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L; (-1L)] ((Some (-1L)))
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 [(-10L); (-30L); 8L; (-60L); (-80L); (-7L); (-90L); (-100L); (-110L); (-20L)] ((Some (-100L)))
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 [(-90L); 11L; 13L; 16L; 12L; 15L; 15L; 15L] ((Some 11L))
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 [5L; 3L; 7L; 8L; 1L; 9L; (-1L); 0L] ((Some 0L))
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 [1L; (-3L); (-4L); 5L] ((Some (-3L)))
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 [15L; 12L; (-61L); 16L; 12L; 53L; 10L; 14L; 15L; 15L; 15L] ((Some 10L))
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 [1L; 2L; 3L; 3L; 5L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L] ((Some (-8L)))
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 [11L; 15L; 13L; 16L; 12L; 10L; 14L; 15L; 15L; 11L; 15L] ((Some 11L))
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 [1L; 2L; 3L; 3L; 5L; (-7L); 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L; (-8L); 5L] ((Some (-8L)))
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 [11L; 15L; 12L; (-61L); 16L; 12L; 10L; 14L; 15L; 15L; 15L] ((Some 10L))
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 [5L; 3L; 9L; (-80L); 1L; 9L; (-1L); 0L] ((Some (-1L)))
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 [1L; 1L; 74L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; (-20L); (-2L)] ((Some (-2L)))
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 [(-10L); (-20L); (-50L); (-61L); (-70L); (-80L); (-90L); (-101L); (-110L); (-20L); (-20L)] ((Some (-101L)))
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 [1L; 5L; 7L; 9L; 11L; 13L; 22L; 15L; 17L; 19L; 21L; 12L; 23L; 13L; 1L] ((Some 5L))
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 [23L; 16L; 13L; 11L; 9L; 7L; 16L; 1L] ((Some 7L))
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 [5L; 7L; 9L; 8L; (-81L); 2L; 9L; (-1L); (-10L); 0L] ((Some (-10L)))
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 [(-10L); (-20L); (-51L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-90L); (-20L)] ((Some (-90L)))
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 [1L; 1L; 74L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-60L); 3L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L; 7L] ((Some (-2L)))
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 [(-90L); 11L; 13L; 20L; 14L; 15L; 15L] ((Some 11L))
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 [11L; 13L; 16L; 15L; 12L; 14L; 15L; 15L; 15L; 15L; 14L] ((Some 12L))
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 [23L; 16L; 14L; 11L; 9L; 7L; 16L; 1L; 11L] ((Some 7L))
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 [11L; 15L; 13L; 16L; 12L; 5L; 14L; 15L; 15L; 15L] ((Some 11L))
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 [11L; 15L; 13L; 14L; 16L; (-11L); 12L; 10L; 14L; 15L] ((Some 10L))
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 [1L; (-1L); 1L; (-1L); (-2L); 12L; 2L; 1L; (-2L)] ((Some (-1L)))
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 [(-10L); (-30L); 8L; (-60L); (-80L); (-7L); (-90L); (-100L); (-110L); (-20L); (-20L)] ((Some (-100L)))
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 [1L; 2L; 3L; 3L; 5L; (-7L); 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); 2L; (-6L); (-7L); (-8L); (-10L); 2L; (-8L)] ((Some (-8L)))
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 [5L; 3L; 8L; 2L; 1L; 9L; (-10L); 0L; 5L] ((Some 0L))
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 [(-90L); 11L; 13L; 16L; 12L; 15L; 15L] ((Some 11L))
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 [(-10L); (-20L); (-30L); 8L; (-60L); (-80L); (-90L); (-110L); (-10L); (-60L)] ((Some (-90L)))
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 [11L; 15L; 13L; (-20L); 14L; 16L; (-11L); 12L; 10L; 14L; 15L] ((Some (-11L)))
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 [1L; 2L; 3L; 3L; 5L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); 2L; (-6L); (-7L); (-8L); (-10L); 2L; (-8L); 10L] ((Some (-8L)))
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 [(-10L); (-20L); (-30L); (-30L); (-61L); (-69L); (-80L); (-90L); (-100L); 7L; 4L; 13L] ((Some (-90L)))
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 [23L; 21L; 19L; 17L; 15L; 13L; 5L; 11L; 9L; 7L; 5L; 1L; 5L] ((Some 5L))
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 [1L; 2L; 3L; 3L; 5L; 6L; (-11L); 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L; 1L] ((Some (-10L)))
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 [5L; 7L; 9L; 11L; 13L; 22L; 15L; 17L; 19L; 21L; 12L; 23L; 13L] ((Some 7L))
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); 15L; (-110L); (-30L); (-90L); (-50L); (-110L)] ((Some (-100L)))
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 [11L; 15L; 13L; 16L; 12L; 14L; 15L; 16L] ((Some 12L))
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 [(-10L); (-20L); (-9L); (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-110L); (-10L); (-51L)] ((Some (-100L)))
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 [(-10L); (-20L); (-30L); (-30L); (-61L); (-69L); (-90L); (-100L); 7L; 4L; (-110L)] ((Some (-100L)))
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 [(-5L); 1L; 2L; 3L; 3L; 5L; 6L; (-11L); 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L; 1L] ((Some (-10L)))
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 [1L; 2L; 3L; 4L; 5L; 7L; 8L; 9L; 10L; (-1L); (-2L); (-3L); (-5L); (-6L); 3L; (-7L); (-8L); (-9L); (-10L); (-8L)] ((Some (-9L)))
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 [11L; 12L; 13L; 16L; 19L; 12L; (-80L); 15L; 15L; 15L] ((Some 11L))
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 [(-5L); (-90L); 11L; 13L; 16L; (-3L); 15L; 12L; 14L; 15L; 15L; 15L] ((Some (-5L)))
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 [1L; 1L; 1L; (-1L); 12L; 2L; 1L] ((Some 1L))
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 [(-10L); (-20L); (-50L); (-61L); (-70L); (-80L); (-100L); (-110L); (-20L); (-80L)] ((Some (-100L)))
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 [1L; 1L; (-1L); (-2L); 12L; 2L; 1L] ((Some (-1L)))
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 [(-90L); 11L; 13L; 20L; 12L; 14L; 15L; 9L] ((Some 9L))
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 [11L; 15L; 13L; 16L; 12L; 10L; 15L; 15L; 11L; 16L] ((Some 11L))
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 [1L; 1L; 1L; (-1L); 2L; 12L; 2L; 1L] ((Some 1L))
    printfn "ok 299 HEP_OK_TOKEN"
    check 300 [1L; 9L; 2L; 3L; 3L; 5L; (-7L); 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-6L); (-7L); (-8L); (-10L); 2L; (-8L)] ((Some (-8L)))
    printfn "ok 300 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 301 [(-10L); (-20L); (-30L); 8L; (-60L); (-80L); (-90L); (-110L); (-10L)] ((Some (-90L)))
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 [15L; 13L; 16L; (-70L); 12L; 14L; 15L; 15L] ((Some 12L))
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 [5L; 3L; 7L; 8L; 2L; 9L; (-1L); (-10L); 0L] ((Some (-1L)))
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 [(-90L); 11L; 13L; (-20L); 8L; 21L; 14L; 15L; 13L] ((Some (-20L)))
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 [23L; 16L; 13L; 11L; 9L; 7L; 7L; 5L; 1L; 11L] ((Some 5L))
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 [11L; (-20L); 15L; 13L; 16L; 12L; 14L; 15L; 15L] ((Some 11L))
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 [(-5L); 1L; 3L; 3L; 5L; 6L; (-11L); 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L; 1L] ((Some (-10L)))
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 [0L; (-60L); 2L; 0L; (-1L); (-2L); 12L; 2L; 1L; (-60L)] ((Some (-2L)))
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 [1L; 2L; 3L; 3L; (-6L); 5L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-8L); (-10L); 2L] ((Some (-8L)))
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-80L); (-90L); (-100L); (-50L); (-30L)] ((Some (-90L)))
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 [1L; 1L; 2L; 1L; 0L; (-1L); (-2L); (-2L); 16L] ((Some (-1L)))
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 [0L; (-60L); 2L; 0L; 0L; (-30L); 12L; 2L; 1L; (-60L)] ((Some (-30L)))
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 [11L; 15L; 13L; 16L; 12L; 14L; 15L; 15L; 16L; 15L; 15L] ((Some 12L))
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 [23L; 16L; 13L; 11L; (-80L); 7L; 5L; 1L; 11L] ((Some 1L))
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 [1L; 2L; 3L; 5L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-4L); (-3L); (-4L); (-6L); (-7L); (-8L); (-10L); 2L; 2L; 2L] ((Some (-8L)))
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 [(-30L); 11L; 13L; 8L; 14L; 0L] ((Some 0L))
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 [11L; 15L; 12L; (-61L); 16L; 23L; 10L; 14L; 15L; 15L; 15L] ((Some 10L))
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 [14L; (-100L); (-90L); 11L; 13L; 20L; 14L; 15L; 15L; 15L; 15L] ((Some (-90L)))
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 [(-10L); (-19L); 46L; (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); 74L; (-100L); (-110L); (-10L); (-40L)] ((Some (-100L)))
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 [11L; 12L; 13L; 16L; 19L; 12L; 13L; 15L; 15L; 12L] ((Some 12L))
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 [5L; 3L; 7L; 8L; (-10L); 9L; (-1L); (-10L); 0L] ((Some (-1L)))
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 [15L; 13L; 16L; (-70L); 12L; 14L; 15L; 15L; 15L; 13L] ((Some 12L))
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 [(-5L); (-90L); 11L; 13L; 16L; (-3L); 12L; 14L; 15L; 15L; 15L] ((Some (-5L)))
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 [11L; 15L; 12L; 15L; (-61L); 16L; 23L; 14L; 15L; 15L; 15L] ((Some 11L))
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 [1L; 1L; 1L; 2L; (-1L); (-2L); 12L; 2L; (-10L)] ((Some (-2L)))
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 [(-2L); 1L; 2L; 3L; 3L; 5L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-6L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L] ((Some (-8L)))
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 [(-90L); 11L; 13L; 8L; 17L; (-81L); 15L] ((Some (-81L)))
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 [5L; 3L; 7L; 8L; 8L; (-6L); 1L; 9L; (-1L); (-10L); 0L; (-10L); (-80L); 7L] ((Some (-10L)))
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 [(-10L); (-20L); (-51L); (-30L); (-40L); (-50L); (-60L); (-80L); (-90L); (-100L); (-2L); (-110L); (-10L); (-70L); (-60L)] ((Some (-100L)))
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 13L; 5L; 6L; 7L; 7L; 8L; 6L] ((Some (-1L)))
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 [1L; 2L; 3L; 3L; (-6L); 5L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-8L); (-10L); 2L] ((Some (-8L)))
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 [23L; 21L; 19L; 17L; 15L; 13L; 5L; 11L; 9L; 8L; 5L; 1L; 5L; 15L] ((Some 5L))
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 [11L; 13L; 13L; 16L; 12L; 14L] ((Some 12L))
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 [1L; 9L; 2L; 3L; 2L; 3L; 5L; (-7L); 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L; (-8L)] ((Some (-8L)))
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 [(-20L); (-30L); (-50L); (-60L); (-20L); (-80L); (-90L); (-100L); (-50L); (-30L)] ((Some (-90L)))
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 [0L; 2L; (-3L); (-4L); 10L; 2L; (-61L); 1L] ((Some (-4L)))
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 [23L; 16L; 14L; 11L; 7L; 16L; 1L; 11L] ((Some 7L))
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 [(-2L); 1L; 2L; 3L; 3L; 5L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-6L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L); 2L] ((Some (-8L)))
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 [1L; 1L; (-1L); (-2L); 12L; 13L; 2L; 1L; 12L] ((Some (-1L)))
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 [1L; 1L; 2L; 2L; (-4L)] ((Some 1L))
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); 16L; 2L; 3L; 3L; 4L; 5L; 13L; 5L; 6L; 7L; 7L; 8L; 6L; 3L] ((Some (-1L)))
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 [15L; 12L; (-61L); 16L; 12L; 53L; 10L; (-3L); 15L; 15L; 15L] ((Some (-3L)))
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 [1L; 1L; 1L; (-80L); (-2L); 2L; 3L] ((Some (-2L)))
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 [(-10L); (-20L); (-30L); (-50L); (-61L); (-70L); (-80L); (-90L); (-90L); (-100L); (-110L)] ((Some (-100L)))
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 [1L; 3L; 3L; 5L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-5L); (-6L); (-7L); 8L; (-8L); (-10L); (-2L); 2L; 3L; (-10L)] ((Some (-8L)))
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 [(-10L); (-20L); (-30L); (-30L); (-61L); (-69L); (-90L); (-100L); 7L; 4L; (-110L); (-90L)] ((Some (-100L)))
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 [1L; 1L; 74L; 1L; 0L; 0L; (-1L); (-1L); 74L; (-2L); (-2L); (-60L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L] ((Some (-2L)))
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 [(-10L); (-20L); (-31L); (-30L); (-61L); (-69L); (-90L); (-100L); 7L; 4L; (-110L)] ((Some (-100L)))
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 [11L; 15L; 13L; 16L; 12L; 14L; 15L; 15L; 15L; 15L] ((Some 12L))
    printfn "ok 349 HEP_OK_TOKEN"
    check 350 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-20L); (-8L); (-10L); (-4L)] ((Some (-10L)))
    printfn "ok 350 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 351 [(-10L); (-20L); (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-79L); (-90L); (-100L); (-110L); (-10L); (-70L); (-60L)] ((Some (-100L)))
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 [(-10L); (-20L); (-9L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-110L); (-10L)] ((Some (-100L)))
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 [1L; 5L; (-50L); 9L; 11L; 13L; 15L; 17L; 19L; 21L; 10L; (-80L); 11L] ((Some (-50L)))
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 [11L; 12L; 13L; 16L; 19L; 12L; (-80L); 15L; 15L; 15L; 15L] ((Some 11L))
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 [1L; 1L; 1L; 0L; (-1L); (-2L); 2L; 3L; (-2L)] ((Some (-1L)))
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 [5L; 9L; (-80L); 9L; (-1L); 0L] ((Some (-1L)))
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 [5L; 3L; (-2L); 2L; 1L; (-1L); (-10L); 0L] ((Some (-2L)))
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 [(-90L); 11L; 13L; 12L; 14L; 15L; 15L] ((Some 11L))
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 [(-90L); 11L; 13L; 13L; 12L; 14L; 15L; 15L] ((Some 11L))
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 [(-10L); (-20L); (-30L); 13L; (-61L); (-70L); (-80L); (-90L); (-90L); (-100L); (-30L)] ((Some (-90L)))
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 [(-90L); 11L; 13L; 20L; 12L; 14L; 8L; 15L; 9L] ((Some 8L))
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 [1L; 2L; 1L; 0L; (-1L); (-2L); (-2L); 0L; 16L; 2L] ((Some (-1L)))
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 [1L; 1L; 74L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 11L; 8L; 1L] ((Some (-1L)))
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 [1L; 1L; 1L; 0L; 0L; (-1L); (-19L); (-2L); 2L; 2L; 3L; 3L; 4L; 5L; 5L; 5L; 7L; 7L; 8L] ((Some (-2L)))
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 [5L; 3L; 7L; 8L; 8L; (-6L); 1L; (-5L); 9L; (-1L); (-10L); 0L; (-10L); (-80L)] ((Some (-10L)))
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 [(-90L); 11L; 13L; 16L; 13L; 14L; 15L; 15L] ((Some 11L))
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 [11L; 74L; 13L; 16L; 15L; 13L; 14L; 15L; 15L; 15L; 15L; 13L] ((Some 13L))
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 [1L; 5L; (-50L); 9L; 11L; (-50L); 13L; 15L; 17L; 19L; 21L; 10L; 23L; 9L] ((Some 1L))
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 [11L; 15L; 13L; 16L; 12L; 10L; 14L; 15L; 15L; 15L; 16L] ((Some 11L))
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 [1L; 2L; 1L; 0L; (-1L); (-2L); (-2L); 17L; 2L; (-2L)] ((Some (-1L)))
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 [1L; 2L; 3L; 3L; 5L; (-7L); 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L; 3L] ((Some (-8L)))
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 [1L; 2L; 3L; 3L; 5L; (-7L); 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-11L); (-8L); (-10L); 2L; (-8L); 5L] ((Some (-10L)))
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 [(-30L); 11L; 13L; (-51L); 8L; 14L; 0L; (-30L)] ((Some (-30L)))
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 [(-10L); (-20L); (-50L); (-61L); (-70L); (-80L); (-100L); (-110L); (-20L); (-70L)] ((Some (-100L)))
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 [(-10L); (-9L); (-40L); (-50L); (-69L); (-70L); (-80L); (-90L); (-100L); (-110L); (-10L)] ((Some (-100L)))
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 [1L; 1L; (-1L); 1L; (-1L); (-2L); 12L; 2L; 1L; (-2L); 2L] ((Some (-1L)))
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 [1L; 1L; 2L; 1L; 0L; (-1L); (-70L); (-2L); 16L; 2L; 3L; 1L] ((Some (-2L)))
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 [2L; 1L; 2L; (-3L); (-4L); 5L; 2L] ((Some (-3L)))
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 [1L; 2L; 3L; 4L; 5L; 5L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-101L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L] ((Some (-10L)))
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 [11L; 15L; 12L; 15L; (-40L); (-61L); 16L; 23L; 14L; 15L; 15L; 15L] ((Some (-40L)))
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 [(-90L); 11L; 13L; 12L; 15L; 15L] ((Some 11L))
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 [1L; 1L; 74L; 13L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 11L; 8L; 1L; 6L] ((Some (-1L)))
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 [23L; 15L; 13L; 11L; 9L; 7L; 5L; 1L; 9L] ((Some 5L))
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 [1L; 1L; 1L; (-80L); (-2L); 2L] ((Some (-2L)))
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 [11L; 15L; 13L; 16L; 12L; 10L; 15L; 13L; (-51L); 15L; 16L] ((Some 10L))
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 [1L; 2L; 0L; 1L; 1L; (-1L); 12L; 10L; 2L; 1L] ((Some 0L))
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 [(-10L); (-9L); (-40L); (-50L); (-69L); (-70L); (-80L); (-90L); (-100L); (-110L); (-10L); (-9L)] ((Some (-100L)))
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 [(-90L); 11L; 13L; 16L; 15L; 12L; 14L; 53L; 15L; 16L] ((Some 11L))
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 [1L; 1L; 74L; 1L; 0L; 0L; (-1L); (-1L); 74L; (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L] ((Some (-1L)))
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 [(-10L); (-20L); (-30L); (-30L); (-61L); (-69L); (-91L); (-100L); 7L; 4L; (-110L); (-90L)] ((Some (-100L)))
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 [(-10L); (-20L); (-9L); (-30L); (-40L); (-50L); 22L; (-60L); (-70L); (-80L); (-90L); (-100L); (-110L); (-10L)] ((Some (-100L)))
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 [1L; 1L; 2L; (-4L); (-4L); 2L] ((Some 1L))
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 [(-10L); (-20L); (-9L); (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-100L); (-110L); (-10L); (-51L)] ((Some (-100L)))
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 [(-10L); (-20L); (-30L); (-50L); (-60L); (-70L); (-79L); (-90L); (-100L); (-110L)] ((Some (-100L)))
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 [(-30L); 11L; 1L; 46L; 8L; 14L; 0L] ((Some 0L))
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 [(-90L); 11L; 13L; 20L; 15L; 15L] ((Some 11L))
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 [1L; 5L; (-50L); 11L; 13L; 15L; 17L; 19L; 10L; 23L; 11L] ((Some 1L))
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 [1L; (-1L); 1L; (-1L); 1L; (-1L); (-2L); 12L; 2L; 1L; (-2L); 2L] ((Some (-1L)))
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 [(-1L); 1L; 2L; 1L; (-2L); 0L; (-2L); (-2L); 0L; 16L; 2L; 2L] ((Some (-1L)))
    printfn "ok 399 HEP_OK_TOKEN"
    check 400 [(-10L); (-20L); (-90L); (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-110L); (-10L); (-10L)] ((Some (-90L)))
    printfn "ok 400 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 401 [(-100L); 1L; 1L; 0L; 0L; (-1L); (-2L); 16L; 2L; 3L; 3L; 4L; 5L; 13L; 5L; 6L; 7L; 7L; 8L; 6L; 3L] ((Some (-2L)))
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 [2L; 4L; 5L; 5L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-101L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L] ((Some (-10L)))
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); 2L; 2L; 3L; 3L; 4L; 5L; 5L; 5L; 7L; 7L; 8L; 4L] ((Some (-1L)))
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 [5L; 3L; 7L; 8L; 2L; 1L; 9L; (-1L); (-10L); 0L; (-1L)] ((Some (-1L)))
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 [1L; 3L; 3L; 5L; 6L; 7L; 9L; 10L; (-2L); (-3L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L; 3L; (-10L)] ((Some (-8L)))
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 [1L; 9L; 2L; 3L; 2L; 3L; 5L; (-7L); 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 53L; (-8L); 1L; (-7L)] ((Some (-8L)))
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 [(-90L); 11L; 13L; 16L; 15L; 12L; 14L; 53L; 15L] ((Some 11L))
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 [1L; 2L; 3L; 3L; 5L; 6L; 7L; 9L; 10L; 0L; (-1L); (-2L); (-3L); (-5L); (-6L); (-7L); (-6L); (-10L); 2L; 3L] ((Some (-7L)))
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 [(-10L); (-30L); 8L; (-60L); (-80L); (-7L); 6L; (-100L); (-110L); (-20L)] ((Some (-100L)))
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); 16L; 2L; 3L; 3L; 4L; 5L; 13L; 5L; 6L; 7L; 7L; 8L; 6L; 3L; 0L] ((Some (-1L)))
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 [1L; 1L; 2L; (-4L); 1L] ((Some 1L))
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 [1L; 2L; 3L; 5L; (-7L); 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); 2L; (-6L); (-7L); (-8L); (-10L); 2L; (-8L)] ((Some (-8L)))
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 [(-90L); 11L; 13L; 16L; 13L; 14L; 16L; 15L] ((Some 11L))
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 [1L; 2L; 3L; 5L; 6L; 7L; 10L; (-1L); (-2L); (-3L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L] ((Some (-8L)))
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 [(-10L); (-20L); (-30L); (-50L); (-60L); (-70L); (-79L); (-90L); (-100L)] ((Some (-90L)))
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 [5L; 9L; 8L; (-80L); 1L; 9L; (-1L); (-10L); 0L] ((Some (-10L)))
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 [(-10L); (-19L); (-61L); (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); 74L; (-100L); (-110L); (-10L); (-40L)] ((Some (-100L)))
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 [11L; 15L; 13L; 16L; 12L; 10L; 15L; 13L; (-51L); 16L] ((Some 10L))
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 [(-90L); 11L; 13L; (-20L); 8L; 17L; 14L; 15L] ((Some (-20L)))
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 [(-10L); (-20L); (-10L); 13L; 8L; (-60L); (-80L); (-90L); (-100L); (-110L); (-20L)] ((Some (-100L)))
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 [(-10L); (-40L); (-50L); (-69L); (-70L); (-80L); (-90L); (-100L); (-110L); (-9L)] ((Some (-100L)))
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 [1L; 2L; 3L; 5L; (-7L); 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); 2L; 19L; (-6L); (-7L); (-8L); (-10L); 2L; (-8L)] ((Some (-8L)))
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 [1L; 2L; 3L; 4L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-7L); (-8L); (-10L); 2L] ((Some (-8L)))
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 [11L; 15L; 12L; (-61L); 16L; 12L; 14L; 15L; 15L; 15L] ((Some 11L))
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 [(-10L); (-20L); (-50L); (-61L); (-70L); (-80L); (-69L); (-90L); (-100L); (-110L); (-20L); (-90L)] ((Some (-100L)))
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 [(-19L); 15L; 23L; 13L; 13L; 74L; 16L; 12L; 10L; 14L; 15L; 14L] ((Some 10L))
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 [(-5L); (-90L); 11L; 13L; 16L; (-3L); 15L; 12L; 15L; 15L; 15L] ((Some (-5L)))
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); 16L; (-110L); (-30L); (-90L)] ((Some (-100L)))
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 [11L; 13L; 13L; 17L; 12L; 14L] ((Some 12L))
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 [5L; 3L; 8L; 2L; 1L; (-5L); (-1L); (-10L); 0L; 1L; 5L] ((Some (-5L)))
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 [15L; 12L; (-61L); 16L; 12L; 53L; 10L; 14L; 15L; 15L; 15L; 10L] ((Some 10L))
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 [1L; 2L; 3L; 3L; 5L; (-7L); 7L; 9L; 10L; (-2L); (-3L); (-4L); (-5L); (-8L); (-6L); (-7L); (-8L); (-10L); 2L; (-8L); (-9L); 3L; 1L] ((Some (-9L)))
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L] ((Some (-1L)))
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 [23L; (-10L); (-30L); 8L; (-60L); (-80L); (-7L); (-90L); (-100L); (-110L); (-20L); (-20L)] ((Some (-100L)))
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 [1L; 2L; (-3L); (-31L); 5L; 1L] ((Some (-3L)))
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 [11L; 15L; 13L; (-20L); 14L; 16L; 15L; 12L; 10L; 14L; 15L] ((Some 10L))
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L; 1L; 1L] ((Some (-1L)))
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 [1L; 1L; 1L; 0L; (-1L); 12L; 2L; 1L] ((Some 0L))
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 [(-19L); 15L; 23L; 2L; 16L; 12L; 10L; 14L; 15L] ((Some 2L))
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 [1L; 1L; (-1L); 1L; (-1L); 3L; (-2L); 12L; 2L; 1L; (-2L); 1L] ((Some (-1L)))
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 [(-1L); (-20L); (-9L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-110L); (-10L)] ((Some (-100L)))
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-1L); 16L; 2L; 3L; 3L; 4L; 5L; 13L; 5L; 6L; 7L; 7L; 8L; 6L; 3L] ((Some 0L))
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 [15L; 12L; (-61L); 16L; 12L; 53L; 10L; (-3L); 15L; 1L; 15L; 15L] ((Some (-3L)))
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 [11L; 15L; 13L; 16L; 12L; 10L; 14L; 15L; (-30L); 15L; 11L; 15L] ((Some 10L))
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 [(-10L); (-20L); (-49L); (-30L); (-40L); (-50L); (-60L); (-80L); (-90L); (-100L); (-50L); (-30L)] ((Some (-90L)))
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 [1L; 5L; 7L; 9L; 11L; 13L; 22L; 15L; 17L; 19L; 21L; 12L; (-40L); 23L; 13L; 1L] ((Some 1L))
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 [(-90L); 11L; 13L; 16L; 12L; 15L; 15L; 15L; 15L] ((Some 11L))
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 [11L; 12L; 13L; 16L; 19L; 12L; 19L; (-80L); 15L; 15L; 15L; 13L; 13L] ((Some 11L))
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 [1L; 5L; (-6L); (-50L); 9L; 11L; 13L; 15L; 17L; 19L; 21L; 23L; 17L] ((Some (-6L)))
    printfn "ok 449 HEP_OK_TOKEN"
    check 450 [(-90L); 11L; 13L; 16L; 12L; 14L; 15L; 15L; 12L] ((Some 11L))
    printfn "ok 450 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 451 [1L; 3L; 3L; 5L; (-7L); 7L; 4L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L; (-8L)] ((Some (-8L)))
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 [5L; (-20L); (-30L); 8L; (-60L); (-80L); (-90L); (-110L); (-10L); (-60L); 5L] ((Some (-90L)))
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 [11L; 13L; 16L; 15L; 12L; 14L; 15L; 15L; 15L; 15L; 14L; 12L] ((Some 12L))
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-80L); (-90L); (-100L); (-50L); (-30L); (-10L); (-50L)] ((Some (-90L)))
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 [(-10L); (-51L); 17L; (-40L); (-50L); (-61L); (-70L); (-80L); (-90L); (-100L); (-90L); (-61L)] ((Some (-90L)))
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 [(-10L); (-50L); 17L; (-40L); (-50L); (-61L); (-70L); (-80L); (-90L); (-100L); (-90L); (-90L)] ((Some (-90L)))
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 [11L; (-101L); 12L; 13L; 16L; 19L; 12L; 13L; 15L; 15L; 12L] ((Some 11L))
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 [(-5L); (-90L); 11L; 13L; 16L; (-3L); 15L; 12L; 0L; 15L; 15L; 15L] ((Some (-5L)))
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 [(-69L); 7L; 9L; (-81L); 2L; 9L; (-1L); (-10L)] ((Some (-69L)))
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 [(-10L); (-20L); (-51L); (-60L); (-70L); (-80L); (-90L); (-100L); (-90L); (-20L)] ((Some (-90L)))
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 [(-10L); (-20L); (-9L); (-51L); (-30L); (-40L); (-50L); (-60L); (-80L); (-90L); (-100L); (-110L); (-10L)] ((Some (-100L)))
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 [(-10L); (-20L); (-51L); (-20L); (-30L); (-40L); (-50L); (-60L); (-80L); (-90L); (-100L); (-2L); (-110L); (-10L); (-70L); (-60L)] ((Some (-100L)))
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 [(-100L); 1L; 1L; 0L; 0L; (-1L); (-2L); 16L; 2L; 3L; 3L; 4L; 5L; 13L; 5L; 6L; 7L; 7L; 8L; 6L; 3L; 7L] ((Some (-2L)))
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 [(-2L); 1L; (-9L); 2L; 3L; 3L; 5L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-6L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L] ((Some (-9L)))
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 0L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); 2L] ((Some (-7L)))
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 [11L; 15L; 21L; 13L; 16L; 12L; 10L; 14L; 15L; 15L] ((Some 11L))
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 [(-10L); (-20L); (-51L); (-60L); (-70L); (-90L); (-100L); (-90L); (-20L)] ((Some (-90L)))
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 [1L; 2L; 1L; 0L; (-1L); (-2L); (-2L); 15L; 2L] ((Some (-1L)))
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 [11L; 15L; 13L; 16L; 12L; 14L; 15L; 15L; 15L; 16L] ((Some 12L))
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 [(-10L); (-20L); (-50L); (-61L); (-70L); (-80L); (-90L); (-100L); (-110L); (-20L); (-80L)] ((Some (-100L)))
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 [(-10L); (-51L); 17L; (-40L); (-11L); (-50L); (-61L); (-70L); (-80L); (-90L); (-100L); (-90L)] ((Some (-90L)))
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 [(-10L); (-20L); (-10L); 8L; (-60L); (-80L); (-90L); (-100L); (-110L)] ((Some (-100L)))
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 [(-81L); 15L; 13L; 16L; 12L; 14L; 15L; 16L] ((Some 12L))
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 [2L; 1L; 1L; 1L; (-3L); (-4L); 2L] ((Some (-3L)))
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 [(-10L); (-20L); (-30L); (-50L); (-61L); (-70L); (-80L); (-90L); (-10L); (-69L); (-110L); (-89L); (-10L)] ((Some (-90L)))
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 [11L; 15L; 13L; 16L; 12L; 10L; 21L; 15L; 15L; 15L; 16L; 15L] ((Some 11L))
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 [1L; 3L; 3L; 5L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-5L); (-6L); (-7L); 8L; (-8L); (-10L); 2L; 3L; (-10L); (-5L)] ((Some (-8L)))
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-90L); (-100L); (-80L); (-110L); (-50L)] ((Some (-100L)))
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 [(-90L); 11L; 15L; 12L; 14L; 15L; 15L] ((Some 11L))
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 [5L; 7L; 9L; 11L; 13L; 22L; 15L; 17L; 19L; 21L; 12L; 23L; 13L; 15L] ((Some 7L))
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 [(-10L); (-20L); (-9L); (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-100L); (-110L); (-10L); (-51L); (-80L)] ((Some (-100L)))
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 [1L; 1L; 1L; 0L; (-1L); 12L; 2L; 1L; 1L] ((Some 0L))
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 [1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L; 6L] ((Some (-1L)))
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 [(-61L); 11L; (-101L); 12L; 13L; 16L; 19L; 12L; 13L; 15L; 15L; 12L] ((Some (-61L)))
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 [(-10L); (-20L); (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-100L); (-60L); (-110L); (-10L); (-70L); (-60L)] ((Some (-100L)))
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 [(-10L); (-20L); (-50L); (-61L); (-70L); (-80L); (-90L); (-100L); (-110L); (-20L); (-80L); (-100L)] ((Some (-100L)))
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 [1L; 3L; 3L; 18L; 5L; (-7L); 7L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); 2L; 19L; (-6L); (-7L); (-8L); (-10L); 2L; (-8L)] ((Some (-8L)))
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 [0L; (-60L); 2L; 0L; (-89L); 0L; (-30L); 12L; 2L; 1L; (-60L)] ((Some (-60L)))
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 [(-10L); (-20L); (-30L); (-50L); (-61L); (-70L); (-80L); (-90L); (-90L); (-100L); (-110L); (-70L)] ((Some (-100L)))
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 [1L; 1L; 74L; 1L; 0L; 0L; (-1L); (-1L); 74L; (-2L); (-2L); (-60L); 2L; 0L; 3L; 3L; 5L; 5L; 5L; 6L; 7L; 7L; 8L] ((Some (-2L)))
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 [15L; 12L; (-61L); 16L; 53L; 10L; (-3L); 15L; 1L; 15L; 53L] ((Some (-3L)))
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 [(-69L); 3L; 9L; (-81L); 2L; 9L; (-1L); (-10L)] ((Some (-69L)))
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 [1L; 1L; 2L; 1L; 0L; (-1L); (-2L); 15L; 16L; 2L; 1L] ((Some (-1L)))
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 [1L; 1L; 74L; 1L; 0L; 0L; (-1L); (-1L); 74L; (-2L); (-2L); (-60L); 2L; 0L; 3L; 3L; 5L; 5L; 5L; 6L; 7L; 7L; 8L; 74L] ((Some (-2L)))
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 [11L; 15L; 12L; 21L; (-61L); 16L; 12L; 10L; 14L; 15L; 15L; 15L] ((Some 10L))
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 [2L; 1L; 1L; 1L; (-3L); (-4L); 2L; (-3L); (-3L); (-3L)] ((Some (-3L)))
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 [1L; 1L; 0L; 74L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; (-70L); 2L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 11L; 8L; 1L] ((Some (-2L)))
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 [(-10L); (-20L); (-51L); 4L; (-69L); (-30L); (-40L); (-50L); 10L; (-70L); (-80L); (-90L); (-100L); (-90L); (-50L)] ((Some (-90L)))
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 [(-10L); 6L; (-109L); (-20L); (-30L); 12L; (-61L); (-70L); (-80L); (-90L); (-100L); (-110L); (-110L)] ((Some (-109L)))
    printfn "ok 499 HEP_OK_TOKEN"
    check 500 [(-79L); (-21L); (-10L); (-20L); (-30L); (-50L); (-60L); (-70L); (-79L); (-90L); (-100L); (-21L)] ((Some (-90L)))
    printfn "ok 500 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 501 [(-10L); (-20L); (-30L); (-50L); (-61L); (-70L); (-80L); (-90L); (-90L); (-100L); (-110L); (-70L); (-90L)] ((Some (-100L)))
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 [5L; 3L; 7L; 8L; 8L; (-6L); 1L; 9L; (-1L); (-10L); 0L; (-10L); 1L; (-80L); 7L; (-6L)] ((Some (-10L)))
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 [5L; 3L; 7L; 8L; 2L; 1L; 9L; 10L; (-10L); 0L; (-1L)] ((Some (-1L)))
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 [1L; 2L; 3L; 3L; 5L; (-7L); 7L; 9L; 10L; (-2L); (-3L); (-4L); (-5L); (-8L); (-6L); (-7L); (-8L); (-10L); (-7L); 2L; (-8L); (-9L); 3L; 1L; 9L] ((Some (-9L)))
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 [1L; 5L; 7L; 9L; 11L; 13L; 22L; 15L; 17L; 19L; 21L; 12L; 23L; 13L; 0L] ((Some 1L))
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 [(-51L); (-10L); (-20L); (-9L); (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-110L); (-52L); (-10L)] ((Some (-100L)))
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 [(-10L); 6L; (-109L); (-20L); (-30L); 12L; (-61L); (-10L); (-70L); (-80L); (-90L); (-20L); (-110L); (-110L)] ((Some (-109L)))
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-80L); (-90L); (-100L); (-110L)] ((Some (-100L)))
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 [14L; (-100L); (-90L); 11L; 13L; 20L; 14L; 15L; 15L; 15L] ((Some (-90L)))
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 [(-10L); (-20L); (-30L); (-40L); (-50L); (-51L); (-60L); (-80L); (-90L); (-100L); (-50L); (-30L)] ((Some (-90L)))
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 [23L; 15L; 13L; 9L; 7L; 5L; 1L; 9L] ((Some 5L))
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 [1L; 5L; 7L; 9L; 11L; 13L; 22L; 15L; 17L; 17L; 21L; 23L] ((Some 5L))
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 [(-11L); (-20L); (-50L); (-61L); (-70L); (-80L); (-90L); (-100L); (-110L); (-20L); (-20L)] ((Some (-100L)))
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 [(-10L); (-20L); 14L; (-10L); 13L; 8L; (-60L); (-80L); (-90L); (-100L); (-110L); (-20L)] ((Some (-100L)))
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 [(-10L); (-10L); (-101L); 8L; (-60L); (-80L); (-90L); (-100L); 22L] ((Some (-100L)))
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 [(-90L); 11L; (-70L); 13L; 14L; 13L; 14L; 15L; 15L] ((Some (-70L)))
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 [(-10L); (-20L); (-60L); (-70L); (-90L); (-100L); (-90L); (-20L)] ((Some (-90L)))
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 [(-10L); (-20L); (-9L); (-9L); (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-110L); (-10L); (-51L)] ((Some (-100L)))
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 [(-10L); (-19L); 46L; (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-100L); 10L; (-110L); (-10L); (-70L)] ((Some (-100L)))
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 [(-8L); (-20L); (-30L); (-40L); (-50L); (-60L); (-80L); (-90L); 12L; (-100L); (-9L); (-110L); (-50L); (-10L); (-50L)] ((Some (-100L)))
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 [5L; 7L; 9L; 8L; (-81L); 2L; 9L; (-90L); (-10L); 0L] ((Some (-81L)))
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 [1L; 3L; 3L; 5L; 6L; 7L; (-6L); 9L; 10L; (-2L); (-3L); (-6L); (-7L); (-8L); (-10L); 2L; 3L; (-10L)] ((Some (-8L)))
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 [(-90L); 11L; 13L; (-90L); 12L; 14L; 15L; 15L] ((Some 11L))
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-80L); (-90L); (-100L); (-50L); (-30L); (-51L); (-10L); (-50L)] ((Some (-90L)))
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 [11L; 15L; (-61L); 16L; 12L; 53L; 10L; 14L; 15L; 15L; 15L] ((Some 10L))
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 [1L; 2L; 3L; 4L; 5L; 5L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-2L); (-101L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); 2L] ((Some (-10L)))
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 [1L; 3L; 3L; 5L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-5L); (-6L); (-7L); 8L; (-8L); (-10L); (-2L); 2L; 3L; (-10L); 6L] ((Some (-8L)))
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 [11L; 12L; 13L; 16L; 19L; 12L; 14L; 15L; 16L; 14L; 16L] ((Some 12L))
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 [11L; 13L; 16L; 13L; 14L; 15L; 15L] ((Some 13L))
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 [1L; 3L; 3L; 6L; 7L; 9L; 10L; (-1L); (-2L); (-3L); (-5L); (-6L); (-7L); 8L; (-8L); (-10L); (-2L); 2L; 3L; (-10L)] ((Some (-8L)))
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 [(-10L); (-20L); (-5L); 13L; (-61L); (-70L); (-10L); (-80L); (-90L); (-100L); (-30L); (-90L)] ((Some (-90L)))
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 [(-10L); (-20L); (-30L); 8L; (-60L); (-80L); (-90L); (-110L); (-10L); (-60L); (-30L)] ((Some (-90L)))
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 [(-10L); (-19L); 46L; (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-21L); (-80L); (-90L); (-100L); (-110L); (-10L)] ((Some (-100L)))
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 [1L; 1L; 5L; (-4L); 1L] ((Some 1L))
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 [(-9L); (-10L); (-40L); (-50L); (-69L); (-70L); (-80L); (-90L); (-100L); (-110L); (-9L); (-40L)] ((Some (-100L)))
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 [(-10L); (-20L); (-30L); (-50L); (-60L); (-70L); (-79L); (-90L); (-100L); (-100L)] ((Some (-90L)))
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 [1L; 5L; (-6L); (-50L); (-80L); 11L; 13L; 15L; 17L; 19L; 21L; 23L; 17L] ((Some (-50L)))
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 [(-10L); (-20L); (-9L); (-9L); (-51L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-4L); (-110L); (-10L); (-51L)] ((Some (-90L)))
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 [15L; 13L; 16L; (-70L); (-109L); 12L; 14L; 15L; 15L; 15L] ((Some (-70L)))
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 [11L; 12L; 13L; 16L; 19L; 12L; (-80L); 15L; (-60L); 15L; 15L; 15L] ((Some (-60L)))
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 [1L; 1L; 1L; (-1L); 16L; 2L; 2L; 3L; 2L] ((Some 1L))
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 [(-10L); (-20L); (-30L); (-50L); (-70L); (-80L); (-90L); (-10L); (-69L); (-110L); (-89L); (-10L)] ((Some (-90L)))
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 [1L; 5L; (-50L); 9L; 11L; 13L; 15L; 3L; 19L; 21L; 10L; 23L; 11L; 13L] ((Some 1L))
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 [5L; 3L; 7L; 8L; 8L; (-6L); 1L; 9L; (-1L); (-10L); (-10L); 1L; (-80L); 7L; (-6L)] ((Some (-10L)))
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 [(-5L); (-3L); (-10L); (-7L); (-20L); (-15L)] ((Some (-15L)))
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 [5L] (None)
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 [3L; 3L; 3L; 3L; 3L] (None)
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 [1L] (None)
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 [1L; 1L; 1L; 1L] (None)
    printfn "ok 549 HEP_OK_TOKEN"
    check 550 [5L; 4L; 3L; 2L; 1L] ((Some 2L))
    printfn "ok 550 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 551 [(-1L); (-2L); (-3L); (-4L); (-5L)] ((Some (-4L)))
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 [0L; 0L; 0L; 0L; 0L] (None)
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 [0L; 1L; 1L; 1L; 1L] ((Some 1L))
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 [1L; 1L; 2L; 2L; 3L; 3L; 4L; 4L; 5L; 5L] ((Some 2L))
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 [23L; 21L; 17L; 15L; 13L; 11L; 9L; 7L; 5L; 1L] ((Some 5L))
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 [23L; 21L; 19L; 17L; 15L; 13L; 11L; 9L; 7L; 5L; 1L; 11L] ((Some 5L))
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 [(-10L); (-20L); (-30L); (-40L); (-50L); 21L; (-70L); (-80L); (-90L); (-100L); (-110L)] ((Some (-100L)))
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 [(-20L); 1L; 1L; 0L; (-1L); (-2L); 2L; 4L] ((Some (-2L)))
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 [1L; 2L; 3L; 4L; 5L; 7L; 8L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-7L); (-8L); (-9L); (-10L)] ((Some (-9L)))
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 [5L; 3L; 7L; 8L; (-30L); 1L; 9L; 23L; (-10L); 0L] ((Some (-10L)))
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 [1L; 2L; (-3L); (-4L); 5L; (-3L)] ((Some (-3L)))
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 [(-20L); 1L; 1L; 0L; (-2L); (-1L); (-2L); 2L; 4L] ((Some (-2L)))
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 [5L; 3L; 7L; 8L; 2L; 1L; 9L; (-1L); 14L; 0L] ((Some 0L))
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); 3L; (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 6L; 7L; 7L; 8L; 0L] ((Some (-1L)))
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L); (-10L); (-8L)] ((Some (-9L)))
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 [(-80L); 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; (-50L); 8L] ((Some (-50L)))
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 [11L; (-4L); 15L; 13L; 16L; 12L; 14L; 15L; 15L] ((Some 11L))
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 [(-20L); 1L; 1L; 1L; (-2L); (-1L); (-2L); 2L] ((Some (-2L)))
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 [1L; 0L; 2L; (-7L); (-10L); (-4L); 5L; (-3L); 1L] ((Some (-7L)))
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 [23L; 21L; 19L; 17L; 15L; 12L; 11L; 9L; 7L; 5L; 1L; 11L] ((Some 5L))
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 [(-20L); 1L; 1L; 1L; (-2L); (-1L); (-2L); (-1L); (-21L); 2L] ((Some (-20L)))
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 [(-4L); 15L; 13L; 16L; 12L; 14L; 15L; 15L; 15L] ((Some 12L))
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 [23L; 21L; 19L; 17L; 15L; 13L; 11L; 9L; 6L; 5L; 1L; 19L] ((Some 5L))
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); 3L; (-2L); (-50L); 3L; 3L; 4L; 5L; 5L; 6L; 7L; 7L; 8L; 0L; 6L] ((Some (-2L)))
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 [23L; 21L; 19L; 17L; 15L; 12L; 11L; 9L; 7L; 5L; 1L; 11L; 11L; 11L] ((Some 5L))
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 [5L; 3L; 3L; 7L; 8L; 2L; 1L; 9L; (-1L); 14L; 0L] ((Some 0L))
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 [1L; 2L; 3L; 4L; 5L; 6L; 8L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L); (-10L); (-8L); 4L] ((Some (-9L)))
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 [(-80L); 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; (-50L); 8L; 7L] ((Some (-50L)))
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 [1L; 1L; 1L; 0L; (-1L); (-1L); (-2L); 2L; (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L] ((Some (-1L)))
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 [(-20L); 1L; 1L; 1L; (-2L); (-1L); (-2L); (-1L); (-21L); 2L; (-1L); 1L] ((Some (-20L)))
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 [(-2L); (-20L); 2L; 1L; (-2L); (-1L); (-2L); 2L; (-2L)] ((Some (-2L)))
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 [(-40L); (-20L); 2L; 1L; (-2L); (-1L); (-2L); 2L; (-2L)] ((Some (-20L)))
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 [23L; 21L; 19L; 17L; 15L; 12L; 11L; 9L; 7L; 5L; 1L; 11L; 5L] ((Some 5L))
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 [23L; 21L; 17L; 15L; 13L; 11L; 9L; 7L; (-90L); 1L] ((Some 1L))
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 [5L; 3L; (-110L); 8L; (-30L); 1L; 9L; 23L; (-10L); 0L; 23L] ((Some (-30L)))
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 [(-8L); 2L; (-3L); (-4L); (-3L); 2L] ((Some (-4L)))
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 [22L; 21L; 19L; 17L; 15L; 13L; 11L; 9L; 6L; 5L; 1L; 19L] ((Some 5L))
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 [5L; 3L; (-110L); 8L; (-2L); (-30L); 1L; 9L; 23L; (-10L); 0L; 23L] ((Some (-30L)))
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 [23L; 14L; 19L; 17L; 15L; 12L; 11L; 9L; 7L; 5L; 1L; 11L; 5L; 7L] ((Some 5L))
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 [1L; 5L; 9L; 13L; 17L; 19L; 21L; 23L] ((Some 5L))
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 [23L; 17L; 21L; 19L; 17L; 15L; 13L; 11L; 9L; 7L; 5L; 1L] ((Some 5L))
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 [(-8L); 3L; (-3L); (-4L); (-3L); 2L] ((Some (-4L)))
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 [3L; 7L; 8L; 2L; 1L; 9L; (-1L); (-10L); 0L] ((Some (-1L)))
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 [5L; 3L; (-110L); 8L; 1L; (-30L); 1L; 9L; 23L; (-10L); 0L; 23L] ((Some (-30L)))
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 [23L; 21L; 19L; 17L; 15L; 12L; 11L; 9L; 7L; (-2L); 1L; 11L] ((Some 1L))
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 [(-8L); 2L; (-3L); (-4L); (-3L); (-3L); 2L] ((Some (-4L)))
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 [1L; 1L; 0L; (-1L); (-2L); 2L; 3L] ((Some (-1L)))
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 [5L; 16L; (-110L); 3L; 7L; 2L; 1L; 9L; (-1L); 14L; 0L; 1L] ((Some (-1L)))
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 [23L; 2L; 19L; 17L; 15L; 12L; 11L; (-2L); 9L; 7L; 5L; 0L; 11L; 5L] ((Some 0L))
    printfn "ok 599 HEP_OK_TOKEN"
    check 600 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L; 7L] ((Some (-1L)))
    printfn "ok 600 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 601 [(-10L); (-20L); (-30L); (-40L); (-50L); (-109L); 21L; (-70L); (-80L); (-90L); (-100L); (-110L)] ((Some (-109L)))
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 [(-4L); (-20L); 15L; 13L; 16L; 12L; 14L; 15L; 15L; 15L; 14L] ((Some (-4L)))
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 [3L; (-20L); (-20L); (-30L); (-40L); (-50L); (-109L); 21L; (-70L); (-80L); (-90L); (-100L); (-110L)] ((Some (-109L)))
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 [(-8L); 3L; (-3L); (-4L); (-3L); (-3L); 2L; (-3L)] ((Some (-4L)))
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 [23L; 21L; 19L; 17L; 15L; 13L; 9L; 9L; 6L; 5L; 1L; 19L] ((Some 5L))
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 [1L; 2L; (-4L); 5L; (-3L)] ((Some (-3L)))
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 [(-8L); 2L; (-3L); (-4L); (-3L); (-3L); 2L; 2L] ((Some (-4L)))
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 [6L; 3L; 7L; 8L; 1L; 9L; (-1L); (-10L); 0L; (-1L)] ((Some (-1L)))
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-1L); (-2L); (-9L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L); (-10L)] ((Some (-9L)))
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 [(-8L); 3L; (-3L); (-4L); 2L] ((Some (-4L)))
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 [(-80L); 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 9L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; (-50L); 8L; 7L] ((Some (-50L)))
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 [1L; 2L; 1L; 0L; (-1L); (-2L); 2L; 3L] ((Some (-1L)))
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 [(-8L); 3L; (-3L); (-5L); 2L] ((Some (-5L)))
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 [1L; 1L; 0L; 1L; 0L; (-1L); (-2L); 8L; 3L] ((Some (-1L)))
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 [1L; 1L; 1L; 0L; (-1L); (-1L); (-2L); 2L; (-2L); 2L; (-80L); 3L; 4L; 5L; 5L; 5L; (-8L); 6L; 7L; 7L; 8L] ((Some (-8L)))
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 [5L; 3L; 3L; 7L; 8L; 2L; 1L; (-50L); (-1L); 14L; 0L] ((Some (-1L)))
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 [1L; 2L; 3L; 22L; 5L; 6L; 8L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L); (-10L); (-8L); 4L] ((Some (-9L)))
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 [(-10L); (-20L); (-30L); (-40L); (-50L); 21L; (-70L); (-50L); (-90L); (-100L); (-110L); (-80L)] ((Some (-100L)))
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 [23L; 2L; 19L; 17L; 15L; 12L; 11L; (-2L); 9L; 7L; 5L; 0L; 11L; 5L; 7L] ((Some 0L))
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 [(-20L); 1L; 1L; 1L; (-1L); 2L] ((Some (-1L)))
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 [5L; 3L; 7L; 8L; (-30L); 1L; 9L; 23L; (-10L); 0L; (-30L)] ((Some (-10L)))
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 [(-80L); 1L; 1L; 0L; 0L; (-1L); (-1L); (-30L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; (-50L); 8L; 4L] ((Some (-50L)))
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 [1L; 1L; 1L; 0L; (-1L); (-2L); 8L; 3L] ((Some (-1L)))
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 [(-20L); 1L; 1L; 1L; (-2L); (-1L); (-2L); (-1L); (-21L); 2L; 6L; (-1L); 1L] ((Some (-20L)))
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 [1L; 2L; 1L; 0L; (-1L); (-2L); 2L; 3L; (-1L)] ((Some (-1L)))
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 [5L; 3L; (-110L); 8L; 1L; (-30L); 1L; 9L; 23L; (-10L); 16L; 23L] ((Some (-30L)))
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 [11L; (-4L); 15L; 16L; 12L; 14L; 15L; 15L] ((Some 11L))
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 [(-8L); (-20L); 3L; (-3L); (-4L); 2L; 3L] ((Some (-8L)))
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 [(-40L); (-20L); 2L; (-2L); (-1L); (-2L); (-2L); 2L; (-2L); (-2L)] ((Some (-20L)))
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 [1L; 5L; 9L; 13L; 17L; 19L; 21L; 23L; 23L] ((Some 5L))
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 [1L; 2L; 3L; 4L; 5L; 7L; 8L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-7L); (-8L); (-9L); (-10L); 9L; (-6L)] ((Some (-9L)))
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 [5L; 3L; 7L; 8L; (-10L); 1L; 9L; 23L; (-10L); 0L; (-30L); 9L] ((Some (-10L)))
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); 3L; (-2L); 2L; 3L; 3L; 5L; 5L; 6L; 7L; 7L; 8L; 0L] ((Some (-1L)))
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 [(-20L); 1L; 1L; (-2L); (-1L); (-2L); 2L; 4L] ((Some (-2L)))
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 [(-2L); (-20L); 2L; 1L; (-2L); (-1L); (-2L); 2L; (-2L); (-2L)] ((Some (-2L)))
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 [23L; 21L; 17L; 15L; 13L; 11L; 9L; 7L; (-90L); 1L; 17L] ((Some 1L))
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 [5L; 3L; (-110L); 7L; (-2L); (-30L); 1L; 9L; 23L; (-10L); 0L; 23L] ((Some (-30L)))
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 [23L; 21L; 17L; 15L; 13L; 11L; 9L; 7L; (-90L); 1L; 17L; 9L] ((Some 1L))
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 [11L; (-4L); 15L; 16L; 12L; (-7L); 15L; 15L] ((Some (-4L)))
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 [1L; 5L; 7L; 9L; 11L; 13L; 15L; 17L; 19L; 21L] ((Some 5L))
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); 3L; (-2L); (-50L); 3L; 3L; 4L; 5L; 6L; 5L; 6L; 7L; 7L; 8L; 0L; 6L] ((Some (-2L)))
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-110L); (-40L)] ((Some (-100L)))
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 [1L; 1L; 1L; 0L; (-1L); (-2L); 8L; 3L; (-1L)] ((Some (-1L)))
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 [(-20L); 1L; 1L; 1L; (-1L); 2L; 2L] ((Some (-1L)))
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 [1L; 2L; 1L; 0L; (-1L); (-2L); 2L; 3L; (-1L); 2L] ((Some (-1L)))
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 [1L; 1L; 0L; 1L; (-1L); (-2L); 8L; 3L] ((Some (-1L)))
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 [1L; 1L; 1L; (-2L); (-1L); (-2L); (-1L); (-21L); 2L] ((Some (-2L)))
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 [1L; 2L; 3L; 22L; 5L; 6L; 8L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); (-8L); 4L; (-10L)] ((Some (-8L)))
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 [5L; 3L; 8L; 2L; 1L; 10L; (-1L); (-10L); 0L; 10L] ((Some (-1L)))
    printfn "ok 649 HEP_OK_TOKEN"
    check 650 [1L; 5L; 9L; 13L; 17L; 19L; 21L; 23L; 23L; 17L] ((Some 5L))
    printfn "ok 650 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 651 [1L; 10L; 13L; 17L; 19L; 21L; 17L] ((Some 10L))
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 [1L; 2L; (-3L); (-4L); 5L; (-3L); 5L; 1L] ((Some (-3L)))
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 [(-10L); (-20L); 21L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-110L); (-40L)] ((Some (-100L)))
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 [(-80L); 1L; 1L; 0L; 0L; (-1L); (-1L); (-30L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; (-50L); 8L; 4L; 5L] ((Some (-50L)))
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 [(-10L); (-20L); (-30L); (-40L); (-100L); (-50L); 21L; (-70L); (-80L); (-90L); (-100L); (-110L)] ((Some (-100L)))
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 [(-20L); 1L; 1L; 1L; 0L; (-2L); (-1L); (-2L); 2L; 4L] ((Some (-2L)))
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 [(-10L); (-20L); (-30L); (-40L); (-50L); 21L; (-70L); (-50L); (-90L); (-100L); (-110L); (-80L); (-100L)] ((Some (-100L)))
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 [5L; 3L; 7L; 7L; 2L; 9L; (-1L); (-10L); 0L] ((Some (-1L)))
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-50L); (-90L); (-100L); (-110L); (-30L)] ((Some (-100L)))
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 [(-20L); 1L; 1L; (-2L); (-1L); (-2L); 2L; 4L; (-20L)] ((Some (-2L)))
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 [2L; 5L; 3L; (-110L); 8L; 1L; (-30L); 1L; 9L; 23L; (-10L); 0L; 23L] ((Some (-30L)))
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 [(-3L); (-8L); 2L; (-3L); (-4L); (-3L); 2L] ((Some (-4L)))
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 [(-80L); 1L; 1L; 0L; 0L; (-1L); (-29L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; (-50L); 8L] ((Some (-50L)))
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 [(-6L); 1L; (-5L); 5L; 9L; 13L; 17L; (-80L); 21L; 23L; 23L] ((Some (-6L)))
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 [23L; 21L; 19L; 17L; 15L; 13L; 9L; 9L; 6L; 5L; 1L; 19L; 21L; 15L] ((Some 5L))
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-50L); (-90L); (-100L); (-110L); (-30L); (-40L)] ((Some (-100L)))
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 [(-20L); 2L; 1L; 1L; 1L; (-1L); 2L; 2L] ((Some (-1L)))
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 [(-4L); (-20L); 15L; 13L; 16L; 12L; 14L; 15L; 15L; 15L; 14L; 14L] ((Some (-4L)))
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 [(-2L); (-20L); 2L; 1L; (-1L); (-2L); 2L; (-2L)] ((Some (-2L)))
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 [(-4L); 15L; 13L; 16L; 12L; (-1L); 15L; 14L; 15L; 15L; 15L] ((Some (-1L)))
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 [(-10L); (-20L); (-30L); (-40L); 2L; (-91L); (-109L); 21L; (-70L); (-80L); (-90L); (-100L); (-110L)] ((Some (-109L)))
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L; (-2L)] ((Some (-1L)))
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 [5L; 3L; 7L; 8L; (-10L); 1L; 9L; 23L; (-10L); 0L; (-30L); 19L] ((Some (-10L)))
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 [(-8L); 3L; (-3L); (-4L); (-3L); (-3L); 2L; (-3L); 2L] ((Some (-4L)))
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 [23L; 21L; 19L; 15L; 13L; 11L; 9L; 7L; 4L; 1L; 11L] ((Some 4L))
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 [(-8L); 3L; (-3L); (-5L); 2L; 2L] ((Some (-5L)))
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 [(-20L); 1L; 1L; 0L; 0L; (-1L); (-2L); 2L] ((Some (-2L)))
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 [(-109L); 23L; 21L; 17L; 15L; 13L; 11L; 9L; 7L; (-90L); 1L; 17L; 9L] ((Some (-90L)))
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 [(-8L); (-10L); (-3L); (-4L); (-3L); (-3L); (-4L)] ((Some (-8L)))
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 [1L; 5L; 7L; 8L; 11L; 13L; 15L; 17L; 19L; 21L; 23L; 21L] ((Some 5L))
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); 3L; (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 6L; 7L; 7L; 8L; 0L; 0L] ((Some (-1L)))
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 [(-10L); (-20L); (-30L); (-40L); (-50L); (-80L); (-90L); (-91L); (-110L)] ((Some (-91L)))
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 [(-4L); 17L; (-20L); 15L; 13L; 16L; 12L; 14L; 15L; 15L; 15L; 14L; 14L] ((Some (-4L)))
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 [(-4L); (-20L); 15L; 13L; 16L; 12L; 13L; 15L; 15L; 15L; 14L; (-20L)] ((Some (-4L)))
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 [0L; 1L; 2L; 1L; 0L; (-1L); (-1L); 2L; 3L] ((Some 0L))
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 [5L; 3L; 7L; 8L; (-30L); 1L; 9L; 23L; (-10L); 0L; 23L] ((Some (-10L)))
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 [1L; 1L; 1L; 15L; (-1L); (-2L); (-1L); (-21L); 2L] ((Some (-2L)))
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 [23L; 2L; 19L; 17L; 15L; 12L; 11L; (-2L); 9L; 7L; 5L; 0L; 11L; 5L; 7L; 5L] ((Some 0L))
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 [(-8L); 1L; (-3L); (-4L); (-3L); (-3L); 2L] ((Some (-4L)))
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 [(-20L); 1L; 1L; 1L; (-2L); (-1L); (-2L); 2L; (-1L); (-21L); 2L; 6L; (-1L); 1L] ((Some (-20L)))
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 [22L; 21L; 19L; 17L; 15L; 13L; 11L; 9L; 5L; 1L; 19L] ((Some 5L))
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 [1L; 2L; (-3L); (-4L); 5L; (-3L); 5L; 1L; (-3L)] ((Some (-3L)))
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-110L); (-90L)] ((Some (-100L)))
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 [5L; 3L; 7L; 7L; 2L; (-100L); 9L; (-1L); (-10L); 5L; 0L] ((Some (-10L)))
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 [2L; 5L; 3L; (-110L); 8L; 1L; 1L; 9L; 23L; (-10L); 0L; 23L] ((Some (-10L)))
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 [5L; 3L; 7L; 8L; (-10L); 1L; 9L; 23L; (-11L); 0L; (-30L); 9L] ((Some (-11L)))
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 [23L; 4L; 21L; 19L; 17L; 15L; 13L; 11L; 9L; 7L; 5L; 1L; 11L] ((Some 4L))
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 [(-61L); (-10L); (-20L); 21L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-110L); (-40L)] ((Some (-100L)))
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 [1L; 1L; 0L; (-1L); (-2L); (-31L); 2L; 3L; (-1L); (-2L)] ((Some (-2L)))
    printfn "ok 699 HEP_OK_TOKEN"
    check 700 [2L; 0L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L); (-10L)] ((Some (-9L)))
    printfn "ok 700 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 701 [23L; 21L; 19L; 17L; 15L; 13L; 9L; 9L; 6L; 5L; 1L; 19L; 21L] ((Some 5L))
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 [1L; 2L; 1L; 0L; (-1L); (-2L); 2L; 3L; 2L] ((Some (-1L)))
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 [5L; 3L; 21L; 7L; 7L; 9L; (-10L); 5L; 0L] ((Some 0L))
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 [23L; 21L; 19L; 17L; 15L; 13L; 9L; 9L; 6L; 5L; 1L; 19L; (-31L); 21L; 15L] ((Some 1L))
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 [(-20L); (-30L); (-40L); (-50L); (-109L); 21L; (-70L); (-80L); (-90L); (-100L); (-110L); (-90L)] ((Some (-109L)))
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 [23L; 21L; 19L; 17L; 16L; 13L; 11L; 9L; 5L; 1L; 11L; 19L] ((Some 5L))
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 [5L; 3L; (-110L); (-1L); (-30L); 0L; 9L; 23L; (-10L); 0L; 23L; 5L] ((Some (-30L)))
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 [1L; 23L; 1L; 15L; (-1L); (-2L); (-1L); (-21L); 2L] ((Some (-2L)))
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-70L); (-110L); (-80L); (-90L); (-100L); (-110L); (-90L); (-90L)] ((Some (-100L)))
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 [(-8L); 0L; (-3L); (-5L); 2L] ((Some (-5L)))
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 [23L; 21L; 17L; 15L; 13L; 11L; 9L; 7L; 5L; 1L; 13L] ((Some 5L))
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 [(-4L); 15L; 13L; 16L; 12L; 14L; 15L; 15L] ((Some 12L))
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 [5L; 3L; 7L; 8L; (-10L); 1L; 9L; 23L; (-10L); 0L; (-30L)] ((Some (-10L)))
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 [1L; (-8L); 3L; 22L; 5L; 6L; 8L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L); (-8L); 4L; (-10L)] ((Some (-8L)))
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 [6L; 3L; 8L; 1L; 9L; (-1L); (-10L); 0L; (-1L); 8L] ((Some (-1L)))
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 [(-80L); 1L; 1L; 0L; 0L; (-1L); (-1L); (-30L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; (-50L); 8L; 5L] ((Some (-50L)))
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 [2L; 0L; 3L; 4L; 5L; 6L; 8L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L); (-10L); 6L] ((Some (-9L)))
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 [(-109L); 23L; 21L; 17L; 15L; 13L; 11L; 9L; (-109L); 7L; (-90L); 1L; 17L; 9L] ((Some (-90L)))
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 [6L; 3L; 8L; 1L; 9L; (-1L); (-10L); (-10L); 0L; 0L; 8L] ((Some (-1L)))
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 [22L; (-11L); 19L; 17L; 15L; 13L; 9L; 9L; 6L; 5L; 1L; 19L; (-31L); 21L; 15L; 19L] ((Some (-11L)))
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 [(-8L); 3L; (-5L); 2L] ((Some (-5L)))
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 [23L; 4L; 21L; (-100L); 17L; 15L; 13L; 11L; 9L; 7L; 5L; 1L; 11L] ((Some 1L))
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 [(-20L); 1L; 1L; 1L; (-2L); (-21L); (-2L); (-1L); (-21L); 2L; 2L] ((Some (-20L)))
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 [23L; 4L; 21L; 19L; 17L; 13L; 11L; 9L; 7L; 1L; 11L] ((Some 4L))
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 [5L; 3L; 8L; 2L; 1L; (-50L); (-1L); 14L; 0L] ((Some (-1L)))
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 [1L; 2L; 0L; (-2L); 2L; 17L] ((Some 0L))
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 [1L; 1L; 1L; 0L; (-1L); (-2L); 17L; 8L; 3L] ((Some (-1L)))
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 [(-5L); (-8L); (-20L); 3L; (-3L); (-4L); (-11L); 3L] ((Some (-11L)))
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L; (-2L); 2L] ((Some (-1L)))
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 [6L; 3L; 7L; 8L; 9L; (-1L); (-10L); 0L; (-1L)] ((Some (-1L)))
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 [5L; 3L; 8L; 2L; 1L; (-1L); 14L; 0L] ((Some 0L))
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 [2L; (-8L); 3L; (-5L); 2L] ((Some (-5L)))
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 [24L; 21L; 19L; 17L; 15L; 12L; 11L; 9L; 7L; 5L; 1L; 11L; 5L] ((Some 5L))
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 [(-40L); (-20L); 2L; (-2L); (-1L); (-1L); (-2L); 2L; (-2L); (-2L)] ((Some (-20L)))
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 [11L; (-4L); 15L; 23L; 16L; 12L; 14L; 15L; (-3L); 15L] ((Some (-3L)))
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 [(-10L); (-20L); (-40L); 2L; (-91L); (-109L); 21L; (-70L); (-80L); (-90L); (-100L); (-110L); (-109L)] ((Some (-109L)))
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 [(-4L); 15L; 13L; 16L; 14L; 12L; 14L; 15L; 15L] ((Some 12L))
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 [1L; 7L; 9L; 11L; 13L; 15L; 17L; 19L; 21L; 23L] ((Some 7L))
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-1L); (-2L); (-9L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L); (-10L); (-4L)] ((Some (-9L)))
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 [22L; 21L; 19L; 17L; 15L; 13L; 11L; 9L; 5L; 5L; 1L; 19L] ((Some 5L))
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 [6L; 3L; 1L; 9L; (-1L); (-10L); 0L; (-1L); 8L] ((Some (-1L)))
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 [(-8L); 2L; (-3L); (-4L); (-3L); 2L; (-3L)] ((Some (-4L)))
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L; (-2L); 2L; (-2L)] ((Some (-1L)))
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 [(-40L); (-20L); 2L; (-2L); (-1L); (-2L); (-2L); 2L; (-2L); (-2L); (-2L)] ((Some (-20L)))
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 [23L; 21L; 19L; 13L; 11L; 9L; 7L; 4L; 1L; 11L] ((Some 4L))
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 [1L; 2L; (-3L); (-4L); 5L; (-2L)] ((Some (-3L)))
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 [23L; 17L; 15L; 13L; 11L; 9L; 7L; (-90L); 1L] ((Some 1L))
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 [1L; 2L; 3L; 4L; 5L; 6L; 8L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-9L); (-10L); (-8L); 4L; (-9L)] ((Some (-9L)))
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-1L); (-2L); (-9L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L); (-10L); (-1L)] ((Some (-9L)))
    printfn "ok 749 HEP_OK_TOKEN"
    check 750 [(-20L); 1L; 1L; (-2L); (-1L); (-2L); 1L; 4L] ((Some (-2L)))
    printfn "ok 750 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 751 [11L; (-4L); 4L; 16L; (-7L); 15L; 15L] ((Some (-4L)))
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 [(-8L); (-10L); (-3L); (-4L); (-4L); (-3L); (-3L); (-4L)] ((Some (-8L)))
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 [5L; 3L; 7L; 8L; (-10L); 0L; 1L; 9L; 23L; (-10L); 0L; 6L; (-30L)] ((Some (-10L)))
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 [22L; (-11L); 19L; 17L; 15L; 13L; 9L; 9L; 6L; 5L; 1L; 13L; 19L; (-31L); 21L; 15L; 19L] ((Some (-11L)))
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 [5L; (-10L); (-20L); (-30L); (-40L); 2L; (-91L); (-109L); 21L; (-70L); (-80L); (-90L); (-100L); (-110L)] ((Some (-109L)))
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 [22L; 21L; 19L; 17L; 15L; 13L; 9L; 9L; 6L; 5L; 1L; 19L; (-31L); 21L; 15L] ((Some 1L))
    printfn "ok 756 HEP_OK_TOKEN"
    check 758 [2L; 3L; 4L; 5L; 6L; 8L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-9L); (-10L); (-8L); 23L; 4L; (-9L)] ((Some (-9L)))
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 [23L; 21L; 19L; 17L; 15L; 13L; 9L; (-1L); 6L; 6L; 1L; 19L; (-31L); 21L; 15L] ((Some (-1L)))
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 [(-20L); 2L; 3L; 22L; 5L; 6L; 8L; 22L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-8L); (-10L); (-8L); 4L; (-10L)] ((Some (-10L)))
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 [23L; 2L; (-90L); 17L; 15L; 12L; 11L; (-2L); 9L; 7L; 5L; (-80L); 0L; 11L; 5L; 7L; 17L] ((Some (-80L)))
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 [5L; 3L; (-110L); (-1L); (-30L); 0L; 9L; 23L; (-10L); 0L; 23L] ((Some (-30L)))
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 [5L; 3L; 21L; 7L; 7L; 9L; 5L; 0L] ((Some 3L))
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 [1L; 2L; 3L; 5L; 7L; 8L; 9L; 10L; (-1L); (-2L); (-3L); (-5L); 14L; (-6L); (-7L); (-7L); (-8L); (-9L); (-10L); 9L; (-6L); (-5L)] ((Some (-9L)))
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 [(-10L); (-20L); (-30L); (-40L); (-60L); (-70L); (-80L); (-90L); (-100L); (-110L); (-90L)] ((Some (-100L)))
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 [5L; (-110L); 8L; (-2L); (-30L); 1L; 9L; 23L; (-10L); 0L; 23L] ((Some (-30L)))
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-1L); (-2L); (-9L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L); (-10L); (-8L)] ((Some (-9L)))
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 [2L; 5L; 3L; (-110L); 8L; 1L; 1L; 9L; (-91L); (-10L); 0L; 23L] ((Some (-91L)))
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 [11L; (-4L); 15L; 13L; 16L; 12L; 14L; 15L] ((Some 11L))
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 [(-20L); (-30L); (-40L); (-50L); (-109L); 21L; (-70L); (-80L); (-90L); (-100L); (-110L); (-90L); (-70L)] ((Some (-109L)))
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 [1L; 5L; 22L; 9L; 13L; 17L; 19L; 21L; 23L; 23L] ((Some 5L))
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 [1L; 20L; 1L; 0L; 1L; (-1L); (-2L); 8L; 4L] ((Some (-1L)))
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 [(-80L); 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; (-50L); 8L; 7L; (-1L)] ((Some (-50L)))
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 [21L; 19L; 17L; 15L; 13L; 11L; 9L; 5L; 1L; 19L] ((Some 5L))
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 [(-10L); (-20L); (-30L); (-40L); (-50L); 21L; (-50L); (-90L); (-100L); (-110L); (-80L); 21L] ((Some (-100L)))
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 [(-10L); (-20L); (-30L); (-40L); (-50L); 21L; (-50L); (-90L); (-100L); (-110L); (-80L); 21L; (-50L)] ((Some (-100L)))
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 [1L; 1L; 1L; 0L; (-1L); (-2L); 8L; 3L; (-1L); (-1L)] ((Some (-1L)))
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 [23L; 17L; 21L; 19L; 17L; 15L; 13L; 11L; 9L; 7L; 5L; 1L; 1L] ((Some 5L))
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 [(-10L); (-20L); (-30L); (-40L); (-50L); (-90L); (-21L); (-91L); (-110L)] ((Some (-91L)))
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 [1L; 1L; 1L; 0L; (-1L); (-2L); 17L; 8L; 11L] ((Some (-1L)))
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-1L); (-2L); (-9L); (-3L); (-4L); (-5L); (-6L); 0L; (-8L); (-9L); (-10L); (-8L)] ((Some (-9L)))
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 [20L; 2L; 1L; 0L; (-1L); (-2L); 2L; 3L; (-1L)] ((Some (-1L)))
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 [23L; 2L; (-90L); 17L; 15L; 12L; 11L; (-2L); 9L; 7L; 5L; (-80L); 0L; 7L; 17L; 2L] ((Some (-80L)))
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 [23L; 19L; 21L; 17L; 15L; 13L; 11L; 9L; 7L; (-90L); 1L; (-1L)] ((Some (-1L)))
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 [(-80L); 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; (-81L); 8L] ((Some (-80L)))
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 [23L; 21L; 19L; 17L; 15L; 13L; 9L; 9L; 6L; 5L; 1L; 21L; 15L] ((Some 5L))
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 [(-60L); (-20L); 1L; 1L; 1L; (-2L); (-1L); (-2L); (-1L); (-21L); 2L; (-1L); 1L] ((Some (-21L)))
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 [23L; 21L; 19L; 17L; 15L; 12L; 11L; 9L; 7L; (-109L); 1L; 11L] ((Some 1L))
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 [(-5L); 1L; 1L; 2L; (-4L); 5L; (-3L)] ((Some (-4L)))
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 [23L; 21L; 19L; 17L; 15L; 12L; 11L; 8L; 9L; 7L; 5L; 1L; 11L; 5L] ((Some 5L))
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 [23L; 2L; (-90L); 17L; 15L; 12L; 11L; (-2L); 9L; 7L; 5L; (-80L); 0L; 11L; 5L; 7L; 17L; 12L; (-90L)] ((Some (-80L)))
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 [1L; 2L; 1L; 0L; (-1L); (-2L); 2L; 3L; (-1L); 2L; (-2L)] ((Some (-1L)))
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 [23L; 21L; 19L; 17L; (-29L); 13L; 9L; 9L; 6L; 5L; 1L; 19L; 21L] ((Some 1L))
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 [(-10L); (-5L); (-30L); (-40L); 2L; (-91L); (-109L); 21L; (-70L); (-80L); (-90L); (-100L); (-110L)] ((Some (-109L)))
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 [6L; 3L; 7L; 8L; 9L; (-1L); (-10L); 1L; (-1L)] ((Some (-1L)))
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 [0L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 6L; 7L; 7L; 8L] ((Some (-1L)))
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 [1L; 9L; 3L; 4L; 5L; 6L; 8L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-9L); (-10L); (-8L); 4L; (-9L)] ((Some (-9L)))
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 [5L; 3L; 21L; 7L; 7L; 9L; (-10L); 5L; 0L; 9L] ((Some 0L))
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 [5L; 3L; 7L; 8L; (-30L); 1L; 9L; 23L; (-10L); 0L; 0L; (-30L); 7L] ((Some (-10L)))
    printfn "ok 799 HEP_OK_TOKEN"
    check 800 [23L; 21L; 19L; 15L; 13L; 11L; 9L; 7L; 4L; 1L; 11L; 11L] ((Some 4L))
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 [1L; 5L; 9L; 13L; 11L; 17L; 19L; 21L; 23L] ((Some 5L))
    printfn "ok 801 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 802 [5L; 3L; 9L; 2L; 1L; 10L; (-1L); (-10L); 0L; 10L] ((Some (-1L)))
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 [23L; 21L; 19L; 17L; 16L; 11L; 9L; 5L; 1L; 11L; 19L] ((Some 5L))
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 [1L; 2L; 3L; 4L; 5L; 7L; 8L; 9L; 10L; (-1L); (-2L); (-9L); (-5L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L); (-10L); (-1L)] ((Some (-9L)))
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-3L); 3L; (-2L); (-50L); 3L; 3L; 4L; 5L; 5L; 6L; 7L; 7L; 8L; 0L; 6L] ((Some (-3L)))
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 [13L; 21L; 19L; 17L; 16L; 11L; 9L; 5L; 1L; 11L; 13L; 2L; 19L] ((Some 2L))
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); 3L; (-2L); (-50L); 3L; 3L; 4L; 5L; 5L; 6L; 7L; 7L; 8L; 0L; 6L; 1L] ((Some (-2L)))
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 [1L; 2L; 1L; 0L; (-1L); (-2L); 3L; 3L; (-1L); (-60L); (-1L); 2L; (-2L)] ((Some (-2L)))
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 [11L; 14L; 13L; 16L; 12L; 14L; 15L] ((Some 12L))
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 [(-10L); (-20L); 21L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-100L); (-110L); (-90L); (-40L)] ((Some (-100L)))
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 [1L; 2L; 1L; 0L; (-1L); (-2L); (-81L); 3L; (-1L)] ((Some (-2L)))
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; (-20L); 10L; (-1L); (-2L); (-9L); (-3L); (-4L); (-5L); (-6L); 0L; (-8L); (-9L); (-10L); (-8L)] ((Some (-10L)))
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 [1L; 1L; 1L; 0L; (-1L); (-1L); (-2L); 2L; (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 5L; 7L; 7L; 8L] ((Some (-1L)))
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-91L); (-100L); (-110L); (-90L)] ((Some (-100L)))
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 [(-10L); (-20L); (-30L); (-40L); (-50L); 21L; (-70L); (-50L); (-90L); (-100L); (-110L); (-80L); (-100L); (-40L)] ((Some (-100L)))
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 [(-10L); (-20L); (-30L); (-40L); (-50L); (-60L); (-70L); (-80L); (-1L); (-90L); (-100L); (-110L); (-40L)] ((Some (-100L)))
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 [5L; 3L; 7L; 8L; 2L; 1L; (-1L); (-10L); 0L] ((Some (-1L)))
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 [23L; 21L; 17L; 15L; 13L; 11L; 9L; 7L; 5L; 8L; 1L; 13L; 9L] ((Some 5L))
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 [(-8L); 3L; (-3L); (-5L); (-3L)] ((Some (-5L)))
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 [1L; 2L; 3L; 4L; 5L; 7L; 8L; 9L; 10L; (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-7L); (-8L); (-9L); (-10L); (-7L)] ((Some (-9L)))
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 [(-8L); (-100L); (-10L); (-3L); (-4L); (-4L); (-3L); (-3L); (-4L)] ((Some (-10L)))
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 [(-10L); (-20L); (-30L); (-51L); (-40L); (-50L); (-80L); (-91L); (-110L)] ((Some (-91L)))
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 [1L; 1L; 1L; 0L; 0L; (-1L); (-1L); (-2L); (-2L); 2L; 3L; 3L; 4L; 5L; 5L; 6L; 7L; 7L; 8L; 7L] ((Some (-1L)))
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 [1L; 1L; 1L; (-2L); (-30L); (-1L); (-2L); (-1L); (-21L); 2L; 1L] ((Some (-21L)))
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 [1L; 5L; 9L; 13L; 17L; 19L; 23L; 23L] ((Some 5L))
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 [23L; 17L; 21L; 19L; 17L; 15L; 13L; 11L; 9L; 7L; 5L; 1L; 7L] ((Some 5L))
    printfn "ok 826 HEP_OK_TOKEN"
    ()

[<EntryPoint>]
let main _ =
    chunk0000 ()
    chunk0001 ()
    chunk0002 ()
    chunk0003 ()
    chunk0004 ()
    chunk0005 ()
    chunk0006 ()
    chunk0007 ()
    chunk0008 ()
    chunk0009 ()
    chunk0010 ()
    chunk0011 ()
    chunk0012 ()
    chunk0013 ()
    chunk0014 ()
    chunk0015 ()
    chunk0016 ()
    printfn "OK"
    0
