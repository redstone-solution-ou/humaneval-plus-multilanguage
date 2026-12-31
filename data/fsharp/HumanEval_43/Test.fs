module Test

open System
open Solution

let check (c: int) (numbers: int64 list) (expected: bool) : unit =
    let result = pairsSumToZero numbers
    if result <> expected then
        failwithf "case %d: pairsSumToZero %A returned %b, expected %b" c numbers result expected

let chunk0000 () =
    check 0 [1L; 3L; 5L; 0L] false
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 [1L; 3L; (-2L); 1L] false
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 [1L; 2L; 3L; 7L] false
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 [2L; 4L; (-5L); 3L; 5L; 7L] true
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 [1L] false
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 [(-3L); 9L; (-1L); 3L; 2L; 30L] true
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 [(-3L); 9L; (-1L); 3L; 2L; 31L] true
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 [(-3L); 9L; (-1L); 4L; 2L; 30L] false
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 [(-3L); 9L; (-1L); 4L; 2L; 31L] false
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 [0L; 0L] true
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 [0L; 1L; (-1L)] true
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 [1L; (-1L)] true
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 [1L; (-1L); 0L] true
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 [2L; 4L; (-2L); (-4L)] true
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 [2L; 4L; (-2L); (-4L); 0L] true
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 [2L; 4L; (-2L); (-4L); 6L; (-6L)] true
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 [(-2L); 2L; (-4L); 4L] true
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 [] false
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 [2L; 3L; 4L; 5L; (-9L)] false
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 [2L; (-4L); 4L; (-2L)] true
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 [2L; 4L; (-2L); (-4L); (-2L)] true
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 [2L; (-4L); 5L; 4L; (-2L); (-4L); 6L; (-6L); 2L] true
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 [0L] false
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 [2L; 4L; (-4L); 6L; (-6L)] true
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 [2L; 4L; (-2L); (-4L); 1L; (-2L)] true
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 [2L; 4L; 5L; (-4L); 5L] true
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 [2L; 4L; (-4L); 6L; (-9L)] true
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 [2L; (-4L); 4L] true
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 [2L; 5L; 4L; (-2L); (-4L); 6L; (-6L); 2L] true
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 [2L; 4L; (-2L); (-4L); 1L; (-2L); (-2L)] true
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 [(-2L); 2L; (-4L)] true
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 [(-1L); 75L; (-2L); (-6L); (-1L); 26L; (-54L)] false
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 [0L; 0L; 0L] true
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 [(-2L); 2L; (-4L); 75L; 4L; 4L] true
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 [2L; 3L; (-2L); (-4L); 0L] true
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 [0L; 1L] false
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 [2L; 3L; 0L; 0L] true
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 [5L; 2L; (-4L); 4L] true
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 [2L; 4L; 5L; (-4L); 5L; 4L] true
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 [(-2L); (-1L); 6L; 75L; 4L; 4L] false
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 [(-2L); (-4L); 2L; (-4L)] true
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 [2L; 3L; 4L; 5L; (-9L); 3L] false
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 [1L; 1L; 1L; 1L; 0L; 0L] true
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 [(-2L); (-4L)] false
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 [(-2L); 75L; (-2L)] false
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 [2L; 2L; 4L; 5L; (-4L); 5L] true
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 [(-54L); 5L; 4L; (-2L); (-4L); 6L; (-6L); 2L] true
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 [(-54L); 5L; 5L; 4L; (-2L); (-4L); 6L; (-6L); 2L; 2L] true
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 [(-4L); 5L] false
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 [2L; 5L; 4L; (-4L); 6L; (-6L); 2L; 2L] true
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 [2L; 4L; (-2L); (-4L); 1L; (-2L); 1L] true
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 [2L; 3L; 0L] false
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 [2L; 3L; 4L; 5L; (-9L); 3L; (-9L)] false
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 [1L; 1L; 1L; 1L; 0L; 0L; 1L] true
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 [2L; (-4L); 5L; 4L; (-2L); 6L; 75L; 2L] true
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 [2L; 3L; (-4L)] false
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 [(-4L); 5L; (-4L)] false
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 [5L] false
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 [2L; 4L; 5L; (-9L); 3L] false
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 [(-6L); (-54L); 5L; 4L; (-2L); (-4L); 6L; (-6L); 2L] true
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 [(-2L); 2L; 1L; (-4L); 4L] true
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 [2L; 4L; (-4L); 0L] true
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 [2L; 3L; (-2L); 0L] true
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 [2L; 4L; 5L; (-9L); 3L; 4L] false
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 [(-2L); (-1L); 6L; 75L; 4L; 4L; 75L] false
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 [2L; (-4L)] false
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 [2L; 4L; (-2L); (-4L); (-3L)] true
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 [(-4L); 5L; (-3L); (-4L); (-4L)] false
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 [0L; 0L; (-1L)] true
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 [(-1L)] false
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 [(-2L)] false
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 [2L; 6L; 4L; (-2L); (-4L); 6L; (-6L); 2L] true
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 [2L; 4L; (-4L); (-5L); 0L; 2L] true
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 [0L; 0L; (-1L); 0L] true
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 [(-4L); 5L; (-4L); (-4L)] false
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 [0L; 1L; 0L; 1L; 1L; 1L; 0L; 0L; 1L] true
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 [(-2L); 75L; 75L] false
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 [2L; 6L; 4L; (-2L); (-4L); 6L; (-6L); 2L; (-4L)] true
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 [5L; 5L; 2L; (-4L); 4L] true
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 [2L; (-2L); (-6L); 0L; 2L] true
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 [(-2L); 75L; 75L; (-2L)] false
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 [(-2L); 2L; 1L; 1L; (-4L); 4L] true
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 [2L; 2L; 4L; (-4L); 5L] true
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 [2L; 6L; 4L; (-2L); (-4L); 6L; (-6L); 2L; (-4L); 6L] true
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 [2L; 4L; 5L; (-9L)] false
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 [5L; 2L; 4L; (-4L); 5L; 4L] true
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 [1L; 1L; 1L; 0L; 0L; 0L; 1L] true
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 [1L; (-54L); (-1L)] true
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 [2L] false
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 [(-1L); 75L; (-2L); (-6L); (-1L); 26L; (-54L); 75L] false
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 [2L; 3L; 4L; (-9L); 3L] false
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 [2L; 3L; (-8L); 4L; 2L; (-9L); 3L] false
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 [(-2L); (-2L); 26L] false
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 [(-1L); 5L] false
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 [5L; 5L] false
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 [26L; (-2L); 2L; (-4L)] true
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 [(-2L); 2L; 1L; (-4L); (-4L); 4L] true
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 [2L; 4L; 6L; (-4L); 5L; 4L; 4L] true
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 [(-4L); 5L; (-2L); (-3L); (-4L); (-4L)] false
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 [(-2L); 0L; (-4L)] false
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 [2L; 6L; 4L; (-2L); 6L; (-6L); 2L; (-4L); 6L] true
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 [4L; (-2L); (-4L)] true
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 [(-4L); 5L; (-3L); (-4L); (-4L); 5L] false
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 [(-4L)] false
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 [2L; 6L; 4L; 3L; (-4L); 6L; (-6L); 2L; (-4L); (-4L)] true
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 [0L; 1L; (-1L); 2L; (-2L); 3L; (-3L); 4L; (-4L); 5L; (-5L)] true
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 [1L; 2L; 3L; (-1L); (-2L); (-3L); (-4L); (-5L); 6L; 7L; 8L; 9L; (-6L)] true
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L)] true
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 [1000L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L)] true
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 [1L; 1L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 [10L; (-10L); 5L; (-5L); 3L; (-3L); 1L; (-1L)] true
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 [0L; 0L; 0L; 0L; 0L; 0L; 0L; 0L] true
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 100L; 30L; (-90L); (-70L); 80L; (-30L); (-10L); 10L] true
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 [1L; 2L; 3L; 4L; 5L; 6L; (-7L); (-8L); (-9L); (-10L); (-11L); (-12L)] false
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-6L); (-9L); 2L; 14L] false
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 [1L; 2L; 3L; (-70L); 5L; 6L; (-7L); (-8L); (-9L); (-10L); (-11L); (-12L); 5L] false
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 [10L; 5L; (-5L); 3L; (-3L); 2L; (-1L)] true
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 [10L; (-2L); (-10L); 5L; (-5L); 3L; (-3L); 1L; (-1L)] true
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 [1L; 2L; 3L; (-70L); 5L; 6L; (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); 5L] false
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 [10L; 5L; 3L; 5000L; (-3L); 2L; (-1L); 2L] true
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 [3L; 10L; 5L; (-5L); 3L; (-3L); 2L; (-1L); 3L] true
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 [1L; 2L; 3L; (-70L); 5L; 6L; (-5000L); (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); 5L; (-8L)] false
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 [0L; 0L; 0L; 0L; 0L; 0L; (-1L); 0L; 0L] true
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 [1L; 2L; 3L; (-70L); 5L; 6L; (-7L); (-8L); 6000L; (-10L); (-11L); 5000L; 5L] false
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 [10L; (-2L); 5L; 5L; (-5L); 3L; (-3L); 1L; (-4L)] true
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 [0L; 1L; 0L; 0L; 0L; 0L; 0L; 0L; (-1L); 0L; 0L] true
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 [1L; 1L; 50L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-9L); 2L; 14L] false
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 [0L; 1L; 0L; 0L; 0L; 100L; 0L; 0L; 0L; (-1L); 0L; 0L; (-1L)] true
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 [10L; (-2L); 5L; 5L; (-5L); 3L; (-3L); 1L; (-4L); (-2L)] true
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 [3L; 10L; 5L; (-5L); 3L; (-3L); 2L; (-6L); (-1L); 3L; 5L] true
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 [3L; 10L; 5L; (-5L); (-3L); (-6L); (-1L); 3L; 5L] true
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 [3L; 10L; 5L; (-5L); 3L; (-3L); 2L; (-6L); (-1L); 3L; 5L; 3L] true
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 [1L; 1L; 50L; 1L; 1L; 2L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 [1L; 2L; 3L; (-70L); 5L; 10L; (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); 5L] true
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 [1L; 2L; 3L; 2L; (-70L); 5L; 6L; (-5000L); (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); 5L; (-8L)] false
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 [1000L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); (-4000L); (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L)] true
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 [0L; 0L; 0L; 0L; 0L; 0L; 0L; 1L; 0L; 0L] true
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-10L); (-9L); (-8L); (-7L); (-6L); (-4L); (-3L); (-2L); (-1L)] true
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 [3L; 10L; 5L; (-5L); 3L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L] true
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 [1L; (-2L); 1L; 1L; 1L; 10000L; 1L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 [0L; 0L; 0L; 0L; 0L; 0L; 1L; 0L; 0L; 9000L; 0L] true
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 [3L; 10L; 5L; (-5L); 3L; (-3L); 2L; 7000L; (-1L); 3L; 6L] true
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 [1L; 1L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 [1L; 2L; 3L; (-70L); 5L; 10L; (-7L); (-8L); 6000L; (-10L); (-11L); (-12L)] true
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 [0L; 5L; 1L; (-1L); (-2L); 3L; (-3L); 4L; (-4L); 5L; (-5L); (-2L)] true
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 [10L; 5L; (-5L); 2L; (-3L); 2L; (-1L)] true
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 [10L; 3L; 5000L; (-3L); 2L; (-1L); 2L] true
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 [0L; 1L; 7000L; 0L; 0L; 0L; 100L; 0L; 0L; 0L; (-1L); 0L; 0L; (-1L)] true
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 [1L; 2L; 3L; (-70L); 5L; (-9L); (-13L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L] true
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 [3L; (-6000L); 5L; (-5L); 3L; (-3L); 2L; (-1L); 3L] true
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 [1L; 2L; 3L; (-70L); 5L; (-9L); (-13L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; (-9L)] true
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 [10L; 5L; (-5L); 3L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L] true
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 [1000L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); (-4000L); 5000L; (-5000L); 6000L; (-6000L); (-4000L); (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L)] true
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 [10L; (-2L); (-10L); 5L; (-5L); 3L; (-3L); 1L; 30L; (-1L); (-1L)] true
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 [10L; (-5L); 7L; 3L; (-4L); (-1L); (-9L); 2L; 14L] false
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 [0L; 0L; 0L; 0L; 0L; 1L; 0L; 0L; 9000L; 0L; 0L] true
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 [1L; (-2L); 1L; 1L; 1L; 10000L; 2L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 [3L; (-6000L); 5L; 3L; (-3L); 2L; 2L; (-1L); 3L] true
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 [1L; (-2L); 1L; 1L; 1L; 10000L; 2L; 1L; 1L; (-1L); 80L; (-1L); (-2L); (-1L); (-1L); (-2L)] true
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 [10L; (-2L); 5L; 5L; (-5L); 3L; (-3L); 1L; (-4L); (-2L); 10L] true
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 [1L; (-2L); 1L; 1L; 1L; 10000L; 1L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 [1L; 2L; 3L; (-70L); 5L; 6L; (-7L); (-8L); 6000L; (-10L); (-12L); 5000L; 5L; 5L] false
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 [10L; 5L; 3L; 5000L; (-3L); (-30L); 2L; (-1L); 2L; (-3L)] true
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 [1L; (-2L); 1L; 1L; 1L; 10000L; 2L; 1L; 1L; (-1L); 80L; (-1L); (-2L); (-2L); (-1L); (-1L); (-2L)] true
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 [9L; 5L; (-5L); 3L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L] true
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 [11L; 90L; 3L; 5000L; (-3L); 2L; (-1L); 2L] true
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 [1L; 1L; 6L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 [1L; 1L; 1L; 1L; 1L; 5L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 [1L; 2L; 3L; (-70L); 6L; (-5000L); (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); (-8L)] false
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 [10L; 4L; 5L; (-5L); 3L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L] true
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 [0L; 1L; 0L; 0L; 0L; 0L; 0L; 1L; 0L; 0L] true
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 [1L; (-2L); 1L; 1L; 1L; 10000L; 1L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-2L); (-1L); (-1L)] true
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 [1L; 2L; 3L; (-70L); 5L; (-9L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; (-9L); (-70L)] true
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 [1L; 1L; 50L; 1L; 1L; 80L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 [0L; 1L; 7000L; (-1L); 0L; 0L; 100L; 0L; 0L; 0L; (-90L); (-1L); 0L; 0L; (-1L)] true
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 [1L; (-10L); 3L; (-70L); 6L; (-5000L); (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); (-8L)] false
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 [1L; 2L; 3L; 5L; 10L; (-7L); (-8L); 6000L; (-10L); (-11L); (-12L)] true
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 [10L; 4L; 5L; (-5L); 3L; (-3L); (-12L); (-7L); (-1L); 3L; 5L; 3L] true
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 [0L; 1L; 0L; 0L; 0L; 100L; 0L; 0L; 0L; (-1L); 0L; (-1L); (-1L)] true
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 [1L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 [0L; 1L; (-1L); (-2L); 3L; (-3L); 4L; (-4L); 5L; (-5L)] true
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 [1L; 2L; 3L; (-69L); 5L; 10L; (-7L); (-8L); 6000L; (-10L); (-11L); (-12L)] true
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 [1L; (-2L); 1L; 1L; 1L; 10000L; 1L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 [0L; 1L; 0L; 0L; 0L; 0L; 1L; 0L; 0L] true
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 [9L; 5L; (-5L); 3L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L; (-5L)] true
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 [1L; (-2L); 1L; 1L; 1L; 10000L; (-5L); 2L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 [1L; (-2L); 1L; 1L; 1L; 10000L; 2L; 1L; 1L; 8L; (-1L); 80L; (-1L); (-2L); (-2L); (-1L); (-1L); (-2L)] true
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 [1L; 3L; (-70L); 5L; (-9L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; (-9L); (-10L)] true
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 [3L; 10L; (-5L); 3L; 4L; (-3L); 2L; (-1L); 3L; 3L] true
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 [9L; 5L; (-5L); 3L; (-3L); (-6L); 3L; 5L; 3L; (-5L)] true
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 [1L; (-2L); 1L; 1L; 10000L; (-5L); 2L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 [0L; 1L; 7000L; 0L; 0L; 0L; 100L; 0L; 0L; 0L; (-1L); 0L; 0L; (-1L); 0L] true
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 [1L; 3L; (-70L); 6L; (-9L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; 1000L; (-9L); (-10L); 1000L] true
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 [10L; (-2L); 5L; 5L; (-5L); 3L; (-3L); (-3L); 1L; (-4L); (-2L)] true
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 [10L; (-2L); 5L; 5L; (-5L); 3L; (-3L); (-3L); 1L; (-4L); (-2L); 10L] true
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 [1L; (-2L); 1L; 1L; 1L; 10000L; (-5L); 2L; 1L; (-1L); 80L; (-1L); 9000L; (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 [10L; 10L; (-2L); (-10L); 5L; (-5L); 3L; (-3L); 1L; (-1L)] true
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 [2L; 2L; 3L; (-70L); 6L; (-8L); (-9L); (-10L); (-11L); (-12L); 5L] false
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 [9L; 5L; 3L; (-3L); (-12L); (-6L); 3L; 5L; 3L] true
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 [0L; 1L; 0L; 0L; 100L; 0L; 0L; 0L; (-1L); 0L; (-1L); (-1L); 0L; 1L] true
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-9L); (-8L); (-7L); (-6L); (-4L); (-3L); (-2L); (-1L)] true
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 [1L; 2L; 3L; (-70L); 5L; (-9L); 9L; (-7L); (-6000L); 6000L; (-10L); (-12L); 5L; (-9L); (-70L)] true
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 [10L; (-2L); 5L; 4L; (-5L); 3L; (-3L); 4000L; 1L; (-2L); 10L] true
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 [3L; 10L; (-5L); 3L; 4L; (-3L); 2L; 10L; 3L; (-1L); 3L; (-1000L); 3L] true
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 [1L; (-2L); 1L; 1L; 1L; 10000L; (-5L); 2L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L); 80L; 1L] true
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 [1L; 3L; (-70L); 6L; (-9L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; 1000L; (-9L); (-10L); 1000L; (-9L); 5L] true
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 [9L; 5L; 3L; (-9L); (-3L); (-12L); (-1L); 3L; 5L; 3L; (-5L)] true
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 [10L; (-2L); 5L; (-5L); 3L; (-3L); (-3L); 1L; (-4L); (-2L)] true
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 [10L; (-2L); 5L; 4L; (-5L); 3L; (-3L); 4000L; 1L; (-2L); 10L; 5L] true
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 [4L; 1L; (-2L); 1L; 1L; 1L; 10000L; (-5L); 2L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L); 80L; 1L] true
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 [1L; 2L; 3L; (-70L); 5L; (-9L); (-100L); (-7L); (-8L); 6000L; (-10L); 2000L; 5L; (-9L); (-70L)] false
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 [1L; (-2L); 1L; 1L; 1L; 10000L; 2L; 1L; 1L; 8L; (-1L); 10000L; 80L; (-1L); (-2L); (-2L); (-1L); (-1L); (-2L)] true
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 [3L; 10L; 4L; 5L; (-5L); 3L; (-3L); 2L; (-6L); (-1L); 2L; 5L] true
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 [3L; 5L; (-5L); 3L; (-3L); 2L; 7000L; (-1L); 3L; 6L] true
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 [1L; (-10L); 3L; (-70L); 6L; (-5000L); (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); (-8L); 3L] false
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 [10L; (-2L); 5L; (-5L); 3L; (-3L); (-3L); 1L; (-4L); (-2L); (-2L); (-2L); (-5L)] true
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 [3L; 10L; 5L; (-5L); (-3L); (-1L); 3L; 5L] true
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 [0L; 1L; 7000L; 0L; 0L; 0L; 100L; 0L; 0L; 0L; (-1L); 0L; (-1L); 0L] true
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 [9L; 5L; 3L; (-9L); (-3L); (-12L); (-1L); (-10L); 5L; 3L; (-5L)] true
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 [9L; 5L; 3L; (-3L); (-12L); (-6L); 5L; 3L] true
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 [3L; (-6000L); 5L; 3L; (-3L); 2L; (-1L); 2L] true
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 [1L; 2L; 3L; (-70L); 5L; (-12L); (-9L); (-100L); (-7L); (-8L); 6000L; (-10L); 2000L; 5L; (-9L); (-70L)] false
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 [(-8L); 1L; 2L; 3L; (-70L); 5L; (-7L); (-8L); 6000L; (-10L); (-11L); 5000L; 5L] false
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 [1L; (-2L); 1L; 1L; 1L; 10000L; 2L; 1L; 1L; 8L; (-1L); 80L; (-1L); (-2L); (-1L); (-1L); (-2L)] true
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 [11L; 90L; 3L; 5000L; (-3L); 1L; 2L; (-1L); 2L] true
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 [4L; 1L; (-2L); 1L; (-3L); 1L; 10000L; (-5L); 2L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L); 80L; 1L] true
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 [0L; 1L; 7000L; 0L; 0L; 0L; 100L; 0L; 0L; 0L; (-1L); 0L; (-1L); 0L; 1L] true
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 [1L; 1L; 6L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 [9000L; 1L; 2L; 3L; (-70L); 5L; 10L; (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); 5L] true
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 [3L; 10L; 5L; (-70L); (-5L); 3L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L; 3L] true
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 [3L; 10L; 5L; (-5L); 3L; (-3L); 2L; (-6L); (-1L); 3L; 5L; 3L; (-1L)] true
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 [81L; 1L; (-2L); 1L; 1L; 1L; 10000L; (-5L); 2L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L); 80L; 1L] true
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 [9L; 5L; 3L; (-9L); (-3L); (-12L); (-1L); 3L; 5L; 3L; (-9L)] true
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 [4L; 1L; (-1L); 1L; 1L; 1L; 10000L; (-5L); 2L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L); 80L; 1L] true
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 [10L; (-2L); 5L; 4L; (-5L); 3L; 11L; (-3L); 4000L; 30L; 10L] true
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 [1L; 1L; 50L; 1L; 1L; 2L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 [1000L; (-1000L); 2000L; (-2000L); (-3000L); (-4000L); 5000L; (-5000L); 6000L; (-6000L); (-4000L); (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L)] true
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 [1L; 2L; 3L; 4L; 5L; 6L; (-7L); (-8L); (-10L); (-10L); (-3L); (-11L); (-12L)] true
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 [7L; 1L; 1L; 6L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 [1L; 2L; 3L; 3L; 5L; (-7L); (-8L); (-9L); (-10L); (-11L); (-12L)] false
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-9L); (-8L); (-7L); (-7L); (-4L); (-3L); (-2L); (-1L)] true
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 [1L; 2L; 3L; 2L; (-70L); 5L; 6L; (-5000L); (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); 5L; (-8L); (-12L)] false
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 [1L; (-2L); (-50L); 1L; 80L; 10000L; 1L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 [1L; (-2L); 1L; 1L; 1L; 10000L; (-10000L); 2L; 1L; 1L; 8L; (-1L); 80L; (-1L); (-2L); (-2L); (-1L); (-1L); (-2L)] true
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 [1L; 1L; 50L; 1L; 2L; 2L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 [1L; 1L; 50L; 1L; 1L; 2L; 1L; 1L; (-1L); (-1L); (-1L); 0L; (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 [0L; 1L; 7000L; (-1L); 0L; 0L; 100L; 0L; 0L; 0L; (-90L); (-1L); 0L; (-1L)] true
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 [0L; 1L; 7000L; 0L; (-1L); 0L; 100L; 0L; 0L; 0L; (-1L); 0L; 0L; (-1L); 0L] true
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 [99L; 0L; 1L; 0L; 0L; 100L; 0L; 0L; 0L; (-1L); 0L; (-1L); (-1L); 0L; 1L; (-1L); 1L] true
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 [10L; 5L; (-5L); (-3L); (-12L); (-1L); 3L; 5L] true
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 [1L; 3L; 99L; (-70L); 5L; (-9L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; (-9L); (-10L)] true
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 [(-8L); 1L; 2L; 3L; (-70L); 5L; (-7L); (-8L); 6000L; (-10L); (-11L); 5L] false
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 [3L; 10L; 5L; (-5L); 3L; (-3L); (-6L); (-1L); 3L; 5L; 3L] true
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 [9L; 5L; 3L; (-9L); (-12L); (-12L); (-1L); 3L; 5L; 3L; (-9L)] true
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 [1L; 3L; 99L; (-70L); 5L; (-9L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; (-9L); (-10L); 99L] true
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 [50L; 70L; (-80L); 90L; (-50L); 100L; 30L; (-90L); (-70L); 80L; (-30L); (-10L); 10L] true
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 [9L; 5L; (-5L); 3L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L; 3L] true
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 [1L; (-10L); 3L; (-70L); 6L; (-5000L); (-7L); (-8L); 6000L; (-11L); (-12L); (-8L); 3L] false
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 [10L; (-2L); 5L; 3L; (-3L); 1L; (-2L); 10L] true
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 [10L; 5L; (-5L); (-12L); (-3L); 2L; (-1L); 5L] true
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 [1001L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); (-4000L); 5000L; (-5000L); 6000L; (-6000L); (-4000L); (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L)] true
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 [1000L; (-1000L); 2000L; (-2000L); (-3000L); (-4000L); 5000L; (-5000L); 6000L; (-6000L); (-4000L); (-4L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L); (-1000L)] true
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 [11L; 3L; 5000L; (-3L); 2L; (-1L); 2L] true
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 [1L; 2L; 3L; (-70L); 5L; (-9L); 9L; (-6000L); 6000L; (-10L); (-12L); 5L; (-9L)] true
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L); 9L] true
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 [(-10L); 3L; (-70L); 6L; (-5000L); (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); (-8L)] false
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 [10L; (-10L); 5L; (-5L); 3L; 1L; (-1L)] true
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 [0L; 0L; 7000L; 0L; 0L; 0L; 100L; 0L; 0L; 0L; (-1L); 0L; (-1L); 0L; 1L] true
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 [9L; 5L; (-5L); 3L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L; (-5L); (-12L)] true
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 [1000L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); (-4000L); (-7000L); 8000L; (-8000L); 9000L; 2001L; (-9000L); 10000L; (-10000L)] true
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 [4L; 1L; (-2L); 1L; 1L; 1L; 10000L; (-5L); 2L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L); 1L; (-2L)] true
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 [3L; 10L; 5L; (-5L); 4L; 3L; (-3L); 2L; (-1L); 3L; 5L; 3L] true
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 [5L; 10L; 4L; 5L; (-5L); 3L; (-3L); (-12L); (-7L); (-1L); 3L; 5L; 3L] true
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 [1L; (-10L); 3L; (-70L); 6L; (-5000L); (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); (-8L); 3L; 1L] false
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 [3L; (-70L); 5L; (-9L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; (-9L); (-10L); (-9L)] true
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 [1L; 2L; 4L; 5L; 6L; (-7L); (-8L); (-9L); (-10L); (-11L); (-12L)] false
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 [0L; 0L; 0L; 0L; 0L; 0L; (-1L); 0L] true
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 [0L; 1L; 7000L; (-1L); 0L; 0L; 100L; 0L; 0L; 0L; (-90L); (-1L); 0L; 0L; (-1L); (-1L)] true
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 [10L; 5L; (-5L); (-3L); (-12L); (-1L); 3L; 5L; (-3L)] true
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 [10L; (-2L); 5L; (-2L); (-5L); 3L; (-3L); (-3L); (-4L); (-2L)] true
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 [2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L); 9L; 7L] true
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 [0L; 0L; 0L; 0L; 0L; 0L; 1L; 0L; 0L; 9000L; 0L; 0L] true
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 [10L; 4L; 5L; (-5L); 3L; (-3L); (-12L); (-1L); 3L; 5L; 3L; 3L] true
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L); (-5L)] true
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 [1L; 3L; 6L; (-9L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; 1000L; (-9L); (-10L); 1000L; (-9L); 5L] true
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 [5L; (-5L); (-3L); (-12L); (-1L); 50L; 3L; 5L; (-3L)] true
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-9L); (-8L); (-7L); 81L; (-4L); (-3L); (-2L); (-1L)] true
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 [0L; 0L; 0L; 0L; 0L; 1L; 0L; 0L; 9000L; 0L] true
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 [10L; 5L; 3L; 5000L; 5000L; (-3L); 2L; (-1L); 2L; 5000L] true
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 [3L; 10L; 5L; (-5L); 3L; (-4L); (-6L); (-1L); 3L; 5L; 3L; 5L] true
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 [10L; 4L; 5L; 8000L; (-5L); 3L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L; 10L; (-12L)] true
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-9L); (-8L); (-7L); (-7L); (-4L); (-4L); (-3L); (-2L); (-1L)] true
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 [1L; 2L; 3L; 4L; 5L; 6L; (-7L); (-8L); (-10L); (-10L); (-3L); (-11L); (-12L); 4L] true
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 [10L; (-50L); (-3L); 3L; 1L; (-2L); 10L] true
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L); (-5L); (-1L)] true
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 [3L; 10L; 5L; (-5L); 4L; 3L; (-3L); 2L; (-1L); 3L; 6L; 3L] true
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 [9L; 5L; 3L; 5L; (-9L); (-3L); (-12L); (-1L); 3L; 5L; 3L; (-5L)] true
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 [1001L; (-1000L); 2000L; (-2000L); 3000L; 81L; (-3000L); (-4000L); 5000L; (-5000L); 6000L; (-6000L); (-4000L); (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L)] true
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 [0L; 1L; 7000L; (-1L); 0L; 0L; 0L; 0L; 0L; (-90L); (-1L); 0L; 0L; (-1L); (-1L)] true
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 [1L; 3L; 6L; (-9L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; 1000L; (-9L); (-10L); 1000L; (-9L); 5L; (-9L)] true
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 [10L; (-2L); 5L; 3L; (-2L); 10L] false
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 [1L; 2L; 3L; 5L; (-12L); (-9L); (-100L); (-2000L); 6000L; (-4L); 2000L; 5L; (-9L); (-70L)] true
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 [1L; 3L; (-70L); 5L; 10L; (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); 5L; 1L] true
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 [1000L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); (-7000L); 8000L; (-8000L); (-9000L); 10000L; (-10000L)] true
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 [0L; 0L; 0L; 0L; 0L; 1L; 0L; 0L] true
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 [1L; 1L; 50L; 1L; 1L; 80L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 [10L; 4L; 5L; 8000L; (-5L); 3L; (-3L); (-12L); (-6L); (-1L); 3L; 2001L; 5L; (-6000L); 10L; (-12L)] true
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 [1L; 1L; 3000L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); 2L; (-1L); (-1L)] true
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 [2L; 2L; 3L; (-70L); 5L; (-9L); (-13L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; (-10L)] true
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 [(-4L); 10L; 5L; 3L; 5000L; (-3L); (-30L); 2L; (-1L); 2L; 0L; (-6L); (-3L)] true
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 [9L; 5L; 3L; (-9L); (-3L); (-12L); (-1L); 3L; 5L; 3L; (-9L); (-3L)] true
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 [1L; (-10L); 3L; (-70L); 6L; (-5000L); (-7L); (-8L); 1L; 6000L; (-10L); (-11L); (-12L); (-8L); 3L; 1L; (-5000L)] false
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 [3L; 10L; 5L; (-70L); 10L; 3L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L; 3L] true
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 [0L; 1L; (-1L); 2L; (-2L); 3L; (-3L); 4L; (-4L); (-5L)] true
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 [(-11L); 50L; 1L; 1L; 80L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 [4L; 1L; (-2L); 1L; (-3L); 1L; 10000L; (-5L); 2L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L); (-2L); 81L; 1L] true
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 [10L; 5L; (-5L); 2L; (-3L); 2L; 0L] true
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 [1L; 2L; 3L; (-70L); 5L; 6L; (-7L); (-8L); 6000L; (-10L); (-11L); 5000L; 5L; (-11L)] false
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 [81L; 1L; (-2L); 1L; 1L; 1L; 10000L; (-5L); 2L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 80L; 1L; 1L] true
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 [3L; (-70L); 6L; (-9L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; 1000L; (-9L); (-10L); 1000L] true
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 [(-8L); 1L; 2L; 3L; 3000L; (-70L); 5L; (-7L); (-8L); 6000L; (-10L); (-11L); 5000L] false
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 [11L; 3L; 5000L; (-3L); 4999L; 2L; (-1L); 2L; 4999L] true
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 [1L; 1L; 3000L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); 2L; (-1L); (-1L); 1L] true
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 [10L; (-2L); 5L; 5L; (-5L); 3L; (-3L); (-3L); 1L; (-4L); (-2L); 10L; (-3L)] true
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 [3L; 10L; 5L; (-70L); 10L; 3L; 7L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L; 3L; (-6L)] true
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-5L); 10L; (-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L); (-5L)] true
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 [1000L; 1000L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L); 3000L] true
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 [1L; (-10L); 3L; (-70L); 6L; (-5000L); (-7L); (-8L); 6000L; (-10L); (-11L); (-1L); (-8L); 3L; 1L] true
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 [3L; 10L; 5L; (-5L); 4L; 3L; (-3L); 2L; (-1L); 3L; 5L; 3L; 5L] true
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 [10L; (-2L); 5L; 5L; (-5L); 3L; (-3L); (-3L); 1L; (-4L); (-2L); 4L; 10L] true
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 [(-11L); 50L; 1L; 1L; 80L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 [9L; 5L; 3L; 2001L; (-12L); (-1L); 3L; 5L; 4L; (-9L)] true
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 [1L; 2L; 3L; 5L; (-12L); (-9L); (-100L); (-2000L); 6000L; 2000L; (-4L); 2000L; 5L; (-9L); (-70L); (-9L)] true
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 [(-3L); 10L; 5L; (-5L); (-3L); (-6L); (-1L); 3L; 5L; (-5L)] true
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 [9L; 1001L; 5L; (-5L); 3L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L; (-5L)] true
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 [9000L; 1L; 2L; 3L; (-70L); 5L; 10L; (-7L); (-8L); 6000L; (-10L); (-12L); (-12L); 5L] true
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 [1L; 1L; 50L; 1L; 2L; 2L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 [10L; (-2L); 5L; 3L; (-2L); 10L; 10L] false
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 [10L; (-2L); 5L; 4L; (-6L); 3L; (-3L); 4000L; 1L; (-2L); 10L; 5L; 3L] true
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 [3L; 10L; 5L; 10L; 3L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L; 3L] true
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 [3L; 10L; 5L; (-5L); (-3L); (-6L); (-1L); 4L; 5L] true
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 [0L; 1L; 7000L; (-1L); 0L; 5L; 0L; 100L; 0L; 0L; 0L; (-90L); (-1L); 0L; (-1L)] true
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 [(-9L); 0L; 1L; 0L; 0L; (-10L); 0L; 1L; 0L; 0L] true
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 [4L; 5L; (-5L); 3L; (-3L); (-12L); (-7L); (-1L); (-1L); 3L; 5L; 3L] true
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 [(-11L); 50L; 1L; 1L; 80L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 [9L; 5L; 3L; (-9L); (-3L); (-12L); 4L; (-1L); 3L; 5L; 3L; (-5L)] true
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 [0L; 1L; 7000L; 0L; 0L; 0L; 100L; 0L; 0L; (-1L); 0L; (-1L); 0L; 1L] true
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 [3L; (-5L); 3L; 4L; (-3L); 2L; (-1L); 3L; 3L] true
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 [0L; 1L; (-1L); 10L; (-2L); 3L; (-3L); (-4L); 5L; (-5L)] true
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 [3L; 10L; 5L; (-80L); 2L; (-3L); 2L; 0L] true
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 [10L; (-2L); 5L; (-5L); 3L; (-3L); (-3L); (-2L); (-2L)] true
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 [0L; 0L; 0L; 0L; 0L; 1L; 7L; 0L; 0L; 9000L; 0L; 0L] true
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 [0L; 1L; (-1000L); 0L; 0L; 0L; 100L; 0L; 0L; 0L; (-1L); 0L; (-1L); 1L; 1L] true
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 [10L; 5L; (-5L); 2L; (-3L); 2L; 0L; (-3L)] true
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 [2L; 3L; (-70L); 5L; (-9L); (-14L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; (-9L); 2L] true
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 [10L; (-2L); 5L; 3L; (-2L); 10L; 3L] false
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 [(-70L); (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 3000L; (-5000L); 6000L; (-6000L); (-4000L); (-7000L); 8000L; (-8000L); 9000L; 2001L; (-9000L); 10000L; (-10000L); (-3000L)] true
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 [10L; 5000L; (-10L); 5L; (-5L); 3L; (-3L); 1L; (-1L)] true
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 [11L; 3L; 5000L; (-3L); 2L; (-3000L); (-1L); 2L] true
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 [0L; 0L; 0L; 0L; 0L; 0L; 1L; 0L; 0L] true
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 [9L; 5L; 3L; (-9L); (-3L); (-12L); (-5L); (-1L); 3L; 5L; 3L; (-5L); 5L] true
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 [1L; 2L; 3L; (-70L); 4L; 5L; 6L; (-7L); (-8L); 6000L; (-10L); 5000L] false
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 [9L; 5L; 50L; (-5L); 3L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L; 3L] true
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 [3L; (-6000L); 5L; (-5L); 3L; (-3L); 2L; 3L] true
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 [10L; (-2L); 5L; (-5L); 3L; (-2L); (-3L); (-2L); (-2L)] true
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 [(-10000L); 3L; 10L; 5L; (-70L); 10L; 3L; 7L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L; 3L; (-6L); 5L] true
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 [0L; 2L; 1L; 0L; 0L; 0L; 0L; 0L; 1L; 0L; 0L] true
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 [9L; 5L; 3L; (-9L); (-3L); 80L; (-12L); (-5L); (-1L); 3L; 5L; 3L; (-5L); 5L] true
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 [11L; 3L; 5000L; (-3L); 2L; (-3000L); (-1L); 2L; (-1L)] true
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 [10L; 5L; (-14L); 3L; (-3L); 2L; (-1L); 5L] true
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 [1L; 2L; 4L; 5L; 6L; (-7L); (-8L); (-9L); (-10L); (-11L); (-12L); 2L] false
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 [0L; 1L; 0L; 0L; 0L; 0L; 0L; (-1L); 0L; 0L] true
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 [2L; 1L; 2L; 3L; (-70L); 5L; 6L; (-9L); 9L; (-6000L); 6000L; (-10L); (-12L); 5L; (-9L)] true
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 [1L; (-2L); 81L; 1L; 1L; 10000L; (-5L); 2L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 [10L; 5L; (-5L); (-3L); (-12L); 10000L; 10L; 3L; 5L; 3L] true
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 [0L; 0L; 0L; 0L; 0L; (-1L); 0L; (-1L)] true
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 [1L; (-10L); 3L; (-70L); (-5000L); (-7L); (-8L); 6000L; (-10L); 6000L; (-11L); (-12L); (-8L)] false
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 [10L; 5L; 3L; 5000L; 5000L; (-3L); 2L; (-1L); 2L; 5000L; 10L] true
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 [1L; 3L; (-70L); 6L; (-9L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; 1000L; (-9L); 1000L; 5L] true
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 [1L; (-10L); 3L; (-70L); 6L; (-5000L); (-7L); (-8L); 5999L; (-10L); (-11L); (-12L); (-8L); 3L; 1L] false
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 [1L; 2L; 3L; (-70L); 6L; (-5000L); (-8L); (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); (-8L); 2L] false
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 [9L; 5L; (-5L); 3L; (-2L); (-5L); 3L; 5L; 3L; (-5L)] true
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 [1L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L); (-5L)] true
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 [1L; 2L; (-11L); (-70L); 5L; (-9L); (-13L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L] true
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 [10L; 5L; (-5L); (-3L); (-12L); (-1L); 3L; 5L; 5L] true
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 [3L; 10L; 4L; 5L; (-5L); 3L; (-3L); (-6L); (-1L); 2L; 4L; 5L] true
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 [1L; (-2L); 1L; 1L; 1L; 10000L; 1L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 [1L; 1L; 50L; 1L; 2L; 2L; 1L; (-12L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L; (-1L); (-100L)] true
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); 2000L; (-3L); (-2L); (-1L)] true
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 [9L; 5L; (-5L); 3L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L; (-5L); (-12L); 3L] true
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 [1L; (-6000L); 3L; 4L; 5L; 6L; (-7L); (-8L); (-9L); (-10L); (-11L); (-12L)] false
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 [(-1000L); 2000L; (-2000L); 3000L; (-3000L); (-4000L); 5000L; (-5000L); 6000L; (-6000L); (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L)] true
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 [1L; (-10L); 3L; (-70L); 6L; (-5000L); (-7L); (-8L); 5999L; (-10L); (-11L); 5L; (-12L); (-8L); 3L; 1L; 1L] false
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 [1L; 3000L; 0L; 2001L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); 2L; (-1L); (-1L)] true
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 [0L; 0L; 0L; 0L; (-1L); (-1L); (-1L)] true
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 [3L; 10L; 5L; (-70L); 10L; 3L; 7L; (-3L); (-12L); (-6L); (-1L); 4L; 3L; 5L; 3L; 3L; (-6L); 4000L] true
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 [1L; 2L; 3L; 5L; 10L; (-7L); (-8L); 6000L; (-10L); (-12L); (-12L)] true
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 [7L; 1L; 1L; 6L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); 6000L; (-1L); (-1L); 1L] true
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 [1L; 2L; 3L; 4999L; (-70L); 5L; 6L; (-7L); (-8L); 6000L; (-10L); (-12L); 5000L; 5L; 5L] false
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 [10L; (-2L); 5L; 4L; (-5L); 3L; (-3L); 4000L; 1L; (-2L); 9L; 10L; 5L] true
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 [1001L; (-1000L); 2000L; (-2000L); 3000L; 81L; (-3000L); (-4000L); 5000L; (-5000L); 6000L; (-6000L); (-4000L); (-7000L); 8000L; (-8000L); (-9000L); 10000L; (-10000L)] true
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 [10L; 10L; (-2L); (-10L); 5L; (-5L); 3L; (-3L); (-11L); (-1L)] true
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 [1000L; 1000L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; 2000L; (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L); 3000L; 8000L] true
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 [10L; 10L; (-2L); (-10L); 5L; (-5L); 3L; (-3L); (-11L); (-1L); (-10L); (-10L)] true
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 [1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 [10L; (-2L); 5L; 3L; (-2L); 10L; 3L; 3L] false
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 [1L; 2L; 3L; (-70L); 6L; (-5000L); (-8L); (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); (-8L); 2L; (-8L); (-8L)] false
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 [3L; 10L; 5L; (-5L); 3L; (-4L); (-6L); (-1L); 3L; 3L; 5L] true
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 [(-8L); 2L; 3L; 3000L; (-70L); 5L; (-7L); (-8L); 6000L; (-10L); (-11L); 5000L] false
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 [4L; 1L; (-2L); 1L; 2L; 10000L; (-5L); 2L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L); (-2L); 81L; 1L] true
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 [1L; 1L; 1L; 1L; 1L; 5L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 [0L; 1L; 7000L; 0L; (-1L); 0L; 100L; 0L; (-12L); 0L; (-1L); 0L; 0L; (-1L); 0L] true
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 [3L; (-6000L); 5L; (-5L); 3L; (-3L); 2L; (-1L); 3L; 3L] true
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 [1L; 3L; 6L; (-9L); 10L; (-7L); (-13L); 6000L; (-10L); (-12L); 5L; 1000L; (-9L); (-10L); 1000L; (-9L); 5L; (-9L)] true
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 [1L; 2L; 3L; (-70L); 6L; (-5000L); (-8L); (-7L); 6000L; (-10L); (-11L); (-12L); (-11L); 2L] false
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 [0L; 1L; 0L; 0L; 0L; 1L; 0L; 0L] true
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 [2L; 1L; 2L; 3L; (-70L); 5L; (-9L); (-4000L); (-6000L); 6000L; (-10L); (-12L); 5L; (-9L)] true
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 [9L; 5L; (-5L); 3L; (-3L); (-6L); (-1L); 3L; 5L; 3L; (-5L); (-12L)] true
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 [1L; (-2L); 1L; 1L; 1L; 10000L; 2L; 1L; 1L; 8L; (-1L); 80L; (-1L); (-2L); (-1L); (-2L)] true
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 [1L; 2L; 4L; 5L; 6L; (-7L); (-8L); (-9L); (-10L); (-11L); (-12L); (-12L)] false
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 [1L; 1L; 50L; 51L; 1L; 2L; 2L; 1L; (-12L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L; (-1L); (-100L)] true
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 [10L; (-2L); 5L; 5L; (-5L); 3L; (-3L); 1L; (-4L); 1L] true
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 [10L; 4L; (-2L); 5L; (-5L); (-12L); (-1L); 3L; 5L; 3L; 3L] true
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 [9L; 5L; (-5L); 3L; (-3L); (-6L); (-1L); 4L; 5L; 3L; (-5L); (-12L)] true
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 [9L; 5L; (-5L); 3L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L; 5L; (-12L); 3L] true
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 [9L; 5L; (-5L); 3L; (-3L); (-3000L); (-1L); 4L; 5L; 3L; (-5L); (-12L)] true
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 [9L; (-2000L); 5L; (-5L); 3L; (-3L); (-3000L); (-1L); 4L; 5L; 3L; (-5L); (-12L)] true
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 [1L; 2L; 3L; 5L; (-12L); (-9L); (-100L); (-2000L); 6000L; 2000L; (-4L); 2000L; 5L; (-9L); (-9L)] true
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 [1L; 3L; (-70L); 6L; (-9L); 3000L; (-7L); (-8L); 6000L; (-10L); 5L; 1000L; (-9L); 1000L; 5L] false
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 [3L; (-70L); 5L; (-9L); 10L; (-7L); 99L; 6000L; (-10L); (-12L); 5L; (-9L); (-10L); (-9L)] true
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 [0L; 0L; 0L; 0L; 0L; 0L; 0L; 0L; 0L] true
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 [3L; 10L; 5L; (-5L); 3L; (-4L); (-6L); (-1L); 3L; 5L; 3L; 5L; (-4L)] true
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 [11L; 90L; (-11L); 3L; 4999L; 5000L; (-3L); 2L; (-1L); 2L] true
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 [1L; (-2L); 1L; 1L; 1L; 10000L; 2L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1000L); (-1L); (-1L)] true
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 [(-10L); 3L; (-70L); 6L; (-5000L); (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); (-8L); 3L] false
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 [1L; 1L; 1L; 1L; 1L; 5L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 [1L; (-2L); 1L; 1L; 1L; 10000L; 2L; 1L; 1L; 8L; (-1L); 80L; (-1L); (-2L); (-1L); (-1L); 4999L] true
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 [0L; 0L; 0L; 0L; 0L; (-1L); 0L; 0L] true
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 [3L; 10L; 5L; (-5L); 4L; 3L; (-3L); 2L; (-1L); 3L; 5L; 3L; 5L; 3L] true
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 [0L; 2L; 3L; 2L; (-70L); 10L; 6L; (-5000L); (-7L); 6000L; (-10L); (-11L); (-12L); 5L; (-8L)] true
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 [1L; 3L; (-70L); 5L; (-9L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; (-9L); 10L; (-10L)] true
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 [0L; 1L; 7000L; 0L; 0L; 0L; 100L; 0L; 0L; 0L; (-1L); 0L; (-1L); 1L; 0L; 0L] true
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 [11L; 3L; 5000L; 2L; (-1L); 2L] false
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 [5L; (-5L); (-3L); (-12L); (-1L); 50L; 3L; 5L; (-3L); 5L] true
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 [1L; 3L; (-70L); 90L; (-9L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; 1001L; (-9L); (-10L); 1000L] true
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-9L); (-8L); (-7L); (-7L); (-4L); (-3L); (-2L); (-1L); (-1L)] true
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 [9000L; 1L; 2L; 3L; (-70L); 5L; 10L; (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); 5L; (-70L)] true
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 [1L; 2L; 3L; (-70L); 4L; (-9L); 9L; (-6000L); 6000L; (-10L); (-12L); 5L; (-9L)] true
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 [3L; 9L; 5L; (-5L); 3L; (-3L); 2L; (-1L); (-10000L)] true
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 [0L; 1L; 0L; 0L; 10000L; 100L; 0L; 0L; 0L; (-1L); 0L; (-1L); (-1L)] true
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 [10L; (-2L); 5L; 5L; 3L; (-3L); (-3L); 1L; (-4L); (-2L)] true
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 [1001L; (-1000L); 2000L; (-2000L); 81L; (-3000L); (-4000L); 5000L; (-5000L); 6000L; (-6000L); (-4000L); (-7000L); (-9000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L)] true
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 [1L; 2L; 3L; 5L; (-12L); (-9L); (-100L); (-2000L); 6000L; 2000L; (-4L); 2000L; 5L; (-9L); (-9L); 5L] true
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 [10L; (-2L); 5L; 4L; (-5L); 3L; (-3L); 4000L; 1L; 9L; 10L; 5L] true
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 [1000L; (-1000L); 2000L; 99L; (-3000L); 5000L; (-5000L); 6000L; (-6000L); (-4000L); (-4L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L); (-1000L); (-1000L)] true
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 [10L; (-2L); 5L; 5L; (-5L); 3L; (-3L); (-3L); 1L; (-4L); (-2L); 10L; (-3L); 5L] true
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 [0L; 1L; 7000L; 0L; 0L; 100L; 0L; 0L; 0L; (-1L); 0L; 0L] true
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 [1L; 2L; 3L; 2L; (-70L); 5L; 6L; (-5000L); (-7L); 6000L; (-10L); (-11L); (-12L); 5L; (-8L); (-12L)] false
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 [5L; 3L; (-9L); (-3L); (-12L); (-1L); 1L; 3L; 5L; 4L; (-5L)] true
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 [10L; (-2L); 5L; 3L; (-2L); 10L; 3L; 5L] false
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 [1L; 1L; 1L; 1L; 1L; 1L; (-1L); 0L; (-1L); (-1L); (-1L); 0L; (-1L); (-1L); 1L] true
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 [1L; 3000L; 0L; 2001L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); 2L; (-1L); 2L] true
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 [10L; (-2L); 5L; 4L; (-5L); 3L; 11L; (-3L); 4000L; 30L; 10L; 5L] true
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 [0L; 1L; 7000L; 0L; 0L; 0L; 100L; 1L; 0L; (-1L); 0L; (-2L); 1L; 0L; 0L; 7000L] true
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 [10L; 5L; (-5L); (-6000L); 3L; (-3L); 2L; (-1L)] true
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 [10L; (-2L); 5L; (-5L); 3L; (-3L); (-3L); 1L; 2000L; (-2L); (-2L); (-2L); (-5L)] true
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 [3L; 10L; 5L; (-70L); 1L; 10L; 3L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L; 3L] true
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 [3L; 5L; (-5L); 3L; (-3L); 2L; 7000L; (-1L); 3L; (-5000L); 6L] true
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 [1L; 1L; 50L; 1L; 1L; 2L; 1L; 1L; (-1L); (-1L); (-1L); 0L; (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 [11L; 3L; 5000L; (-3L); 2L; (-3000L); (-1L); 2L; (-2L)] true
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 [3L; (-6000L); 5L; (-5L); 3L; (-3L); 3L; 2L; (-1L); 3L] true
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 [(-1000L); 2000L; (-2000L); 3000L; (-3000L); (-4000L); 5000L; (-5000L); 6000L; (-6000L); (-7000L); 8000L; (-8000L); 9000L; (-9000L); 6L; (-10000L)] true
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 [(-3L); 10L; 5L; (-5L); (-3L); (-6L); (-1L); 3L; 5L; (-5L); (-1L); (-5L)] true
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 [50L; 70L; (-80L); 90L; (-50L); 100L; 30L; (-90L); (-70L); 80L; (-30L); (-10L); 10L; 50L] true
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 [0L; 1L; 6999L; 0L; 0L; 0L; 100L; 0L; 0L; (-1L); 0L; (-1L); 0L; 1L] true
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 [3L; (-70L); (-9L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; (-9L); (-10L); (-6000L); (-6000L); (-6000L)] true
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 [10L; 5L; (-5L); 3L; (-3L); (-3L); (-2L); (-2L)] true
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 [1L; 2L; 3L; 4999L; (-70L); 5L; 80L; 6L; (-7L); (-8L); 6000L; (-10L); (-12L); 5000L; 5L; 5L] false
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 [10L; (-2L); 5L; (-5L); 3L; (-1L); (-3L); (-2L); (-2L); (-2L)] true
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 [4L; 1L; (-1L); 1L; 1L; 1L; 10000L; (-5L); 2L; 1L; 1L; (-1L); 80L; 50L; (-1L); (-1L); (-1L); (-1L); 80L; 1L; 80L] true
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 [9L; (-5L); 3L; (-3L); (-6L); (-1L); 3L; 5L; 3L; (-5L); (-12L)] true
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 [1L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-70L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-2L); (-1L); (-5L)] true
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 [(-3L); 10L; 5L; 10000L; (-5L); (-3L); (-6L); (-1L); 3L; 5L; (-1L); (-5L)] true
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 [1L; 3L; (-70L); 5L; 6L; (-7L); (-8L); (-9L); (-10L); (-11L); (-12L); 5L] false
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 [1L; 3L; (-70L); 6L; (-9L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; 1000L; (-9L); (-10L); 1001L; (-9L); 5L] true
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 [1L; 1L; 50L; 1L; 1L; 2L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L; (-1L)] true
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 [0L; 0L; 0L; 0L; 0L; 0L; (-1L); 0L; 0L; 0L] true
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 [1L; 3000L; 0L; 2001L; 1L; 1L; 1L; 1L; (-1L); (-1L); 2L; (-1L); (-1L); (-1L); 2L; (-1L); 2L; 2L] true
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 [1L; 2L; 3L; 3L; (-70L); 5L; 6L; (-5000L); (-7L); (-10L); (-11L); (-12L); 5L; (-8L); (-12L)] false
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 [0L; 1L; 7000L; 0L; 0L; 0L; 0L; 100L; 1L; 0L; (-11L); 0L; (-2L); 1L; 0L; 0L; 7000L] true
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 [0L; 7000L; 0L; 0L; 0L; 100L; 0L; 0L; 0L; (-1L); 0L; (-1L); 0L; 1L] true
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 [3L; 10L; 4L; 5L; (-5L); 3L; (-3L); 2L; (-6L); (-1L); 2L; 5L; 3L] true
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 [1L; (-2L); 1L; 1L; 10000L; 1L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 [3L; 10L; 5L; (-4L); 4L; 3L; 2L; (-1L); 3L; 5L; 3L] true
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 [1L; 2L; 3L; 5L; (-12L); (-9L); (-100L); 6000L; 2000L; (-4L); 2000L; 5L; (-9L); (-9L)] false
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 [1L; 1L; (-2L); 1L; 1L; 1L; 10000L; (-10000L); 2L; 1L; 1L; 8L; (-1L); 80L; (-1L); (-2L); (-2L); (-1L); (-1L); (-2L); (-2L)] true
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 [0L; 1L; (-3000L); 0L; 0L; 0L; 1L; 0L; 0L] true
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 [1L; 1L; 50L; 1L; 1L; 2L; 1L; 1L; (-1L); (-1L); (-1L); 0L; (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 [1L; 2L; 3L; 4L; 5L; 6L; (-7L); (-9L); (-10L); (-11L); (-12L); 6L] false
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 [1L; 2L; 3L; 5L; (-12L); (-9L); (-100L); (-2000L); 6000L; 2000L; (-4L); 2000L; 2001L; 5L; (-9L); (-9L); 5L] true
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 [10L; 4L; 5L; 3L; (-3L); (-12L); (-7L); (-1L); 3L; 5L; 3L] true
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 [1L; 2L; 3L; (-70L); 6L; (-5000L); (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); (-2L); 6000L] true
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 [10L; (-2L); 5L; 5L; (-5L); 2L; (-3L); 1L; (-4L); (-2L); 10L; (-3L)] true
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 [10L; (-2L); 5L; (-5L); 3L; (-3L); 1L; (-4L); 1L] true
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 [1L; 2L; 3L; 4999L; (-70L); 5L; 80L; 6L; (-7L); (-8L); 6000L; (-10L); (-12L); 5000L; 5L; 5L; 5L] false
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 [(-6000L); 5L; 3L; 2L; 2L; (-2000L); 3L] false
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 [1L; 3L; 6L; (-9L); 11L; (-7L); (-8L); 6000L; (-7L); (-12L); 5L; 1000L; (-9L); (-10L); 1000L; (-9L); 5L; (-9L)] false
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 [4000L; (-17L); 59L; 6000L; 0L; (-6L); (-5L)] false
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 [9L; 7L; 3L; (-9L); (-3L); (-12L); (-5L); (-1L); 3L; 5L; 3L; (-5L); 5L] true
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 [5L; 10L; 4L; 5L; (-5L); 3L; (-3L); (-12L); (-7L); (-1L); 3L; 5L; 3L; 5L] true
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 [4L; 5L; (-5L); 3L; (-3L); (-12L); (-7L); (-1L); (-1L); 7L; 3L; 5L; 3L] true
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 [10L; (-2L); 5L; 4L; (-5L); 3L; (-3L); 4000L; 1L; (-2L); 10L; 1L; 1L] true
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 [1L; (-2L); 1L; 1L; 1L; 2L; 1L; 1L; (-1L); 80L; (-1L); (-2L); (-2L); (-1L); (-1L); (-2L); 1L; 80L] true
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 [10L; 10L; (-2L); (-10L); 5L; 0L; 3L; (-3L); (-11L); (-1L); (-11L)] true
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 [1L; 2L; 3L; (-1L); 8L; (-2L); (-3L); (-4L); (-5L); 6L; 7L; 8L; 9L; (-6L)] true
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 [0L; 1L; 7000L; (-1L); 0L; 0L; 0L; 0L; 0L; (-90L); (-1L); 0L; 0L; (-1L); (-1L); (-1L)] true
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 [1L; (-4L); 50L; 1L; 2L; 50L; 2L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 [5L; 3L; (-9L); (-3L); (-12L); (-1L); 1L; 3L; 5L; 4L; (-5L); (-5L)] true
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 [1L; 2L; 3L; 5L; 10L; (-7L); (-8L); 6000L; (-10L); (-11L)] true
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 [99L; 2L; 3L; 2L; (-70L); 6L; (-5000L); (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); 5L; (-8L); (-12L)] false
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 [(-70L); (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 3000L; (-5000L); 6000L; (-6000L); (-4000L); (-7000L); 8000L; (-8000L); 9000L; 2001L; (-9000L); 10000L; 81L; (-10000L); (-3000L)] true
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 [1L; 2L; 3L; 4L; 5L; 6L; (-7L); (-8L); (-10L); (-10L); (-3L); (-11L)] true
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 [3L; 10L; 5L; 99L; (-5L); 90L; 3L; (-3L); 2L; (-1L); 3L; 5L; 3L; 5L; 3L; 5L] true
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 [1000L; 1000L; 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; 2000L; (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L); 3000L; 8000L] true
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 [1L; 2L; 3L; 2L; (-70L); 5L; 6L; (-5000L); (-7L); 6000L; (-10L); (-12L); (-12L); 5L; (-8L); (-12L)] false
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 [10L; 4L; (-5L); 3L; (-3L); (-12L); (-7L); (-1L); 3L; (-11L); 5L; 3L] true
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 [0L; (-2L); 1L; 0L; 0L; 0L; 0L; 1L; 0L] true
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 [7L; 1L; 1L; 6L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 [(-4L); (-3L); 2L; (-1L); 2L] false
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 [1L; 2L; 3L; (-12L); (-9L); (-100L); (-2000L); 6000L; (-4L); 2000L; 5L; (-9L); (-70L)] true
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 [1L; (-2L); (-50L); 1L; 80L; 10000L; 1L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 [3L; 4L; 10L; (-5L); 3L; 4L; (-3L); 2L; 2L; 10L; 3L; (-1L); 3L; (-1000L); 3L] true
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 [0L; 0L; 1L; 1L; 0L; 0L; 1L; 0L; 4L] true
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 [4L; 5L; (-5L); 3L; (-3L); (-12L); (-7L); 4L; (-1L); 3L; 5L; 3L; 5L] true
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 [3L; 10L; 5L; (-5L); 3L; (-3L); 2L; 3L; 3L] true
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 [1L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-9000L); (-1L); 1L] true
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 [1L; (-2L); 1L; 1L; 1L; 10000L; 2L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 [1L; 3L; (-70L); 6L; (-9L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; 1000L; (-9L); (-10L); (-9L); 5L] true
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 [(-13L); 0L; 1L; 0L; 0L; 0L; 0L; 0L; 0L; (-1L); 0L; 0L] true
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 [0L; 7000L; 0L; 0L; 0L; 100L; 0L; 0L; 0L; (-1L); 0L; (-1L); 1L; 0L; 0L] true
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 [9000L; 1L; 2L; 3L; (-70L); 5L; 10L; (-7L); (-8L); 6000L; (-10L); (-12L); (-12L); 5L; (-12L)] true
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 [3L; 10L; 11L; (-13L); (-5L); (-5L); 3L; (-3L); 2L; 3L; 3L] true
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 [(-8L); 1L; 2L; 3L; 3000L; (-71L); 5L; (-7L); (-8L); 6000L; (-10L); (-11L); 5000L] false
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 [2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-9L); (-8L); (-7L); (-7L); (-4L); (-3L); (-2L); (-1L); (-1L); 9L] true
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 [10L; (-1L); 5L; (-5L); (-3L); (-12L); (-1L); 3L; 5L] true
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 [(-7000L); 1L; 2L; (-11L); (-70L); 5L; (-9L); (-13L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L] true
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 [1L; 2L; 3L; (-70L); 5L; (-9L); (-100L); (-7L); (-8L); 6000L; (-10L); 2000L; 5L; (-9L); 5L; (-70L); 1L; 1L] false
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 [10L; 5L; (-5L); (-12L); (-3L); 2L; (-1L); 5L; 5L; (-3L)] true
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 [1L; 2L; 3L; 4L; 6L; 6L; (-7L); (-8L); (-10L); (-10L); (-3L); (-11L); 6L] true
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 [1L; 2L; 3L; 4L; 5L; 6L; (-7L); (-8L); (-10L); (-3L); (-11L); (-13L); 4L] true
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 [4L; 1L; (-10L); 3L; (-70L); 6L; (-5000L); (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); (-8L)] false
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 [10L; (-2L); 5L; 5L; (-5L); 3L; (-3L); 1L; (-4L); (-2L); 6L; 10L] true
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 [1L; 1L; 1L; 1L; 1L; 5L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-7L); 1L] true
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 [11L; 90L; 3L; 5000L; 59L; 2L; (-1L); 2L] false
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 [3L; 10L; (-5L); 3L; 4L; (-3L); 2L; (-1L); 3L; 2L; 3L] true
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-10L); (-9L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L)] true
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 [10L; (-2L); 5L; 5L; (-5L); (-100L); 3L; (-3L); 1L; (-4L); (-2L)] true
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 [2L; 2L; 3L; 5L; 10L; (-7L); (-8L); 6000L; (-10L); (-11L); (-12L)] true
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 [1L; 1L; 6L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 [3L; 10L; 5L; (-5L); 3L; (-4L); (-6L); 14L; (-1L); 3L; 5L; 3L; 5L] true
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 [1L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-9000L); (-1L); 1L; 1L] true
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 [0L; 2L; 3L; 2000L; 2L; (-70L); 10L; 6L; (-5000L); (-7L); 6000L; (-10L); (-11L); (-12L); 5L; (-8L)] true
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 [10L; (-2L); 5L; 5L; (-5L); (-100L); 3L; (-3L); 1L; (-4L); (-2L); 1L] true
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 [(-10000L); 3L; 90L; 10L; 5L; (-70L); 10L; 3L; 7L; (-3L); (-12L); (-6L); (-1L); 3L; 5L; 3L; 3L; (-6L); 5L] true
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 [9L; 5L; (-5L); 3L; (-3L); (-6L); (-4L); (-1L); 3L; 5L; 3L; (-5L)] true
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 [1L; 1L; 50L; 59L; 1L; 1L; 2L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-2L); 1L] true
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 [0L; 0L; 0L; 0L; 0L; 0L; (-1L); 0L; 99L; 0L; 0L] true
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 [1L; 2L; 3L; (-70L); 5L; (-9L); (-100L); (-7L); (-8L); 6000L; (-10L); 2000L; 5L; (-9L); 5L; (-5000L); 1L] false
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 [10L; (-5L); (-3L); (-12L); (-1L); 5L] true
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 [0L; 1L; (-3000L); 0L; 0L; 0L; 1L; 0L; 1L] true
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 [1L; 3L; (-70L); 5L; (-9L); 10L; (-7L); (-8L); (-10L); (-12L); 5L; (-9L); (-10L)] true
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 [1L; 2L; 3L; (-70L); 5L; 6L; (-7L); (-8L); 6000L; (-10L); (-11L); (-12L); 5L; 1L] false
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 [3L; (-6000L); (-5L); 3L; (-3L); 3L; 2L; (-1L); 3L; 2L] true
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 [10L; (-5L); 7L; 3L; (-4L); (-1L); (-9L); 2L; 14L; 7L] false
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 [3L; 10L; 5L; (-5L); 3L; (-4L); 3L; 5L; 3L; 5L] true
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 [1L; (-2L); 1L; 1L; 1L; 10000L; 2L; 1L; 1L; 8L; (-1L); 10000L; 80L; (-1L); (-2L); (-2L); (-1L); (-1L); (-2L); 1L; 1L] true
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 [10L; 5L; (-5L); (-3L); 2L; 0L; (-3L)] true
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 [9000L; (-10L); 3L; (-71L); 6L; (-5000L); (-7L); (-8L); 6000L; (-10L); (-11L); (-1L); (-8L); 3L; 1L] true
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 [3L; 10L; 3L; 5L; (-5L); 3L; (-3L); (-12L); (-7L); (-1L); 3L; 5L; 3L; 5L] true
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 [1L; 2L; 3L; 2L; (-70L); 5L; 6L; (-5000L); (-7L); 6000L; (-10L); (-5L); (-12L); 5L; (-8L); (-12L)] true
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 [10L; 5L; 14L; 5000L; (-3L); (-30L); 2L; (-2L); (-1L); 2L; (-3L); (-3L)] true
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 [1L; 2L; 3L; 5L; (-12L); (-9L); (-100L); 6000L; 2000L; (-4L); 2000L; 5L; (-9L); (-9L); (-9L)] false
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 [10L; (-2L); 5L; 5L; (-5L); 3L; (-3L); (-3L); 1L; (-4L); (-2L); (-3L)] true
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 [1L; 2L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-11L); (-1L)] true
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 [1L; 2L; 3L; 2L; (-70L); 5L; 6L; (-5000L); (-7L); 6000L; (-10L); (-12L); 5L; (-8L); (-12L)] false
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 [4L; 1L; (-2L); 1L; 1L; 1L; 10000L; (-5L); 2L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 80L; 1L] true
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 [10L; 5L; 14L; 5000L; (-3L); (-30L); 2L; (-2L); (-1L); 2L; (-3L); (-3L); 5L] true
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 [0L; 1L; 7000L; 0L; 0L; 0L; 0L; 100L; 1L; 0L; (-11L); 0L; (-2L); 1L; 2L; 0L; 0L; 7000L] true
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 [1L; (-2L); 80L; 1L; 1L; 30L; 10000L; (-5L); 2L; 1L; 1L; (-1L); 80L; (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 [3L; 10L; 5L; (-5L); 3L; (-4L); (-6L); 14L; (-1L); 3L; 5L; 3L; 5L; 5L] true
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 [1L; 2L; 3L; 4999L; (-70L); 6L; 80L; 6L; (-7L); (-8L); 6000L; (-10L); (-12L); 5000L; (-13L); 5L] false
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 [9L; 5L; (-5L); 3L; (-3L); (-6L); 3L; 5L; 3L; (-5L); 3L] true
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 [1L; 2L; 3L; (-70L); 5L; (-9L); 10L; (-7L); (-8L); 6000L; (-12L); 5L; (-9L); (-12L); (-70L)] false
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 [10L; (-2L); 5L; 5L; (-5L); (-100L); 3L; (-3L); 1L; (-4L); (-2L); 1L; 10L] true
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 [5L; (-2L); 5L; 5L; (-5L); 3L; (-3L); (-3L); 1L; (-4L); (-2L)] true
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 [1L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 [1L; 2L; 3L; (-70L); 5L; (-9L); (-7L); (-8L); 5999L; (-10L); 2000L; 5L; (-9L); 5L; (-5000L); 1L] false
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 [0L; 0L; 1L; 0L; 0L; 0L; 0L; (-1L); 0L; 0L; 0L; 0L] true
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 [(-4L); 10L; 5L; 3L; 5000L; (-3L); (-30L); 2L; (-1L); 0L; (-6L); (-3L)] true
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 [1L; 3L; (-70L); (-1L); (-9L); 10L; (-7L); (-8L); 6000L; (-10L); (-12L); 5L; 1000L; (-9L); (-10L); 1001L; (-9L); 5L] true
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 [1L; 2L; 3L; (-70L); 5L; (-7L); (-8L); 6000L; (-10L); (-11L); 5L; 2L] false
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 [1L; 2L; 3L; 4L; 5L] false
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 [(-1L); (-2L); (-3L); (-4L); (-5L)] false
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 [1L; 2L; (-2L); 3L; (-3L); 4L; (-4L)] true
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 [2147483647L; (-2147483647L)] true
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 [(-1L); 0L; 1L] true
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 [2147483647L] false
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-6L); (-9L); 3L; 14L] false
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 [1L; 1L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-10000L); (-1L); (-1L); (-3L); (-1L)] true
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 [0L; 0L; 0L; 0L; 0L; 100L; 0L; 0L] true
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-5L); (-9L); 3L; 14L; 3L] false
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 [0L; 0L; 0L; 0L; 0L; 0L; 0L; 1L; 0L] true
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 [1L; 2L; (-5L); (-1L); (-2L); (-3L); (-4L); (-5L); 6L; 7L; 8L; 9L; (-6L)] true
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-6L); (-9L); 3L; 14L; (-1L)] false
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-6L); (-9L); 3L; 14L; 3L] false
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 [10L; (-5L); 3L; (-4L); (-1L); 0L; (-6L); (-9L); 3L; 14L; 3L] false
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 [1000L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L); 10000L] true
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 [10L; (-5L); 7L; 3L; (-2L); (-1L); 0L; (-6L); (-9L); 3L; 14L] false
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 [10L; 90L; (-4L); 7L; (-8L); (-4L); (-1L); 0L; (-6L); (-9L); 3L; 14L; (-1L)] false
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 [1L; 2L; 3L; 4L; 5L; 7L; 7L; 8L; 9L; 10L; (-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L)] true
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-9L); 3L; 14L] false
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 [1000L; 6000L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L); (-8000L)] true
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-9L); 3L] false
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 [0L; (-1L); 2L; (-2L); 3L; (-3L); 4L; (-4L); 5L; (-5L); 0L] true
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 [0L; 0L; 0L; 1L; 0L; 100L; 0L; 0L; 0L] true
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 [1L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 [1L; 1L; 2L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-10000L); (-1L); (-1L); (-3L)] true
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 [(-2L); 0L; (-1L); 2L; (-2L); 3L; (-3L); 4L; (-4L); 5L; (-5L); 0L] true
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 100L; 30L; (-90L); (-70L); 80L; (-30L); (-10L); 10L; (-80L)] true
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 100L; 30L; (-90L); (-70L); 80L; (-30L); (-10L); 10000L; 10L; (-80L)] true
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 [0L; 0L; 100L; 0L; 0L; 0L] true
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 [90L; (-4L); 7L; (-8L); (-4L); (-1L); 0L; (-6L); 3L; 14L; (-1L); (-1L)] false
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 [0L; 0L; 0L; (-1L); 0L; 0L; 0L; 0L] true
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 [10L; (-5L); 7L; 4L; (-4L); (-1L); 0L; (-6L); (-9L); 3L; 14L; 0L; 3L] true
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 [0L; (-1L); 2L; (-2L); 3L; (-3L); 4L; (-4L); 5L; 5L; (-5L); 0L] true
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 [3L; 0L; 0L; 1L; 0L; 100L; 0L; 0L; 0L] true
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 100L; 30L; (-90L); (-70L); 80L; (-30L); (-10L); 10L; (-80L); 90L] true
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 [0L; (-1L); 2L; (-2L); 3L; (-50L); (-3L); (-2L); 4L; (-4L); 5L; 5L; (-5L); 0L] true
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-6L); (-9L); 2L; 14L; (-1L)] false
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-5L); (-9L); 3L; 14L; 3L; (-1L)] false
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 [1L; 2L; (-5L); (-1L); (-2L); (-3L); (-4L); 7L; (-5L); 6L; 7L; 8L; 9L; (-6L)] true
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 [1000L; (-1000L); (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); (-9000L); 10000L; (-10000L)] true
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 [1000L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L); (-5000L)] true
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 [10L; (-10L); 5L; 3L; (-3L); 1L; (-1L)] true
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 [0L; 100L; 0L; 0L; 0L] true
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 [0L; (-1L); 2L; (-2L); 3L; (-3L); 4L; (-4L); 5L; (-5L); 0L; (-2L)] true
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 [0L; 0L; 0L; 1L; 0L; 0L; 100L; 0L; 0L; 0L] true
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 [(-2L); 0L; (-1L); (-2L); 3L; (-3L); 4L; (-4L); 5L; (-5L); 0L] true
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 [10L; (-5L); 7L; 2L; (-2L); 3000L; (-6L); (-9L); 3L; 14L] true
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 [(-1L); 0L; 1L; 0L; 0L; (-1L); 0L; 0L; 0L; 0L] true
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 [0L; (-1L); 2L; 3L; (-3L); 4L; (-4L); 5L; (-5L); 0L; (-2L)] true
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 [10L; (-5L); 7L; 3L; (-4L); (-1L); 1000L; (-5L); (-9L); 3L; 14L; 3L] false
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 [11L; (-5L); 7L; 3L; (-4L); 0L; (-9L); 3L] false
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 [(-1L); 0L; 1L; 0L; 0L; (-1L); 0L; 0L; 0L; 0L; 0L] true
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-5L); (-9L); 3L; 14L; 7L; (-1L)] false
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 [1L; 2L; 3L; 4L; 5L; 6L; (-7L); (-8L); (-9L); (-10L); (-12L)] false
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 100L; 30L; (-80L); (-70L); 80L; (-30L); (-10L); 10000L; 10L; (-80L)] true
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 [0L; 0L; 0L; 0L; 0L; 0L; 1L; 0L; 0L; 0L; 0L] true
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 [1L; 2L; 3L; 5L; 5L; 6L; (-7L); (-8L); (-9L); (-10L); (-11L); (-12L)] false
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 [0L; 0L; 0L; 0L; 100L; 0L; 0L] true
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 30L; (-90L); (-70L); 80L; (-30L); (-10L); 10L; (-80L); 90L] true
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 [1000L; 6000L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); (-11L); (-9000L); 10000L; (-10000L); (-8000L)] true
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 [1L; 2L; (-5L); (-1L); (-2L); (-3L); (-4L); (-5L); 6L; 7L; 8L; 9L; (-6L); (-4L)] true
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 [0L; 0L; 1L; 0L; 0L; 100L; 0L; 0L; 0L] true
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 [1L; 1L; 1L; 1L; 1L; 1L; (-1L); 50L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-6L); (-9L); 3L; 14L; (-1L); (-9L)] false
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-5L); (-9L); 14L; 3000L; (-1L)] false
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 100L; (-90L); (-70L); 80L; (-30L); (-10L); 10L; (-80L); 90L] true
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 [0L; (-1L); 2L; (-2L); 3L; (-1000L); 4L; (-10000L); (-4L); 4L; (-5L); 0L; (-2L)] true
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 [0L; 1L; (-1L); 2L; 3L; (-3L); 4L; (-4L); 5L; (-5L)] true
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 [0L; 1L; (-1L); 2L; (-2L); 3L; (-3L); 6L; (-4L); 5L; (-5L)] true
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 [1L; 2L; 3L; 5L; 7L; 7L; 8L; 9L; 10L; (-10L); (-9L); (-8L); (-7L); (-6L); (-4L); (-3L); (-2L); (-1L)] true
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 [(-2L); 0L; (-1L); 4L; (-3L); 4L; (-4L); 5L; (-5L); 0L] true
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 [0L; 0L; 0L; 0L; 0L; 1L; 0L; 1L; 0L; 0L; 1L] true
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 [0L; 0L; 0L; 0L; 0L; 0L; 0L; 2L; 1L; 0L] true
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 [0L; 0L; 0L; 0L; 0L; 1L; 0L; (-80L); 1L; 0L; 0L; 1L] true
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 [0L; 0L; 0L; 0L; 0L; 0L; 0L; 2L; 0L] true
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 [1L; 1L; 1L; 1L; 1L; 1L; 1L; 7L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 [0L; 0L; 1L; 0L; 100L; 0L; 0L; 0L] true
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 [(-12L); (-5L); 7L; 3L; (-4L); 0L; (-9L); 3L] false
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 [10L; (-5L); 3L; (-4L); (-1L); 0L; (-6L); (-9L); 3L; (-50L); 3L] false
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 [(-100L); 50L; (-50L); 70L; (-80L); 90L; (-50L); 100L; 30L; (-90L); (-70L); 80L; (-30L); (-10L); 10L; (-80L); 90L] true
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 [1L; 1L; 2L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-10000L); (-1L); (-1L); (-3L); (-3L)] true
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 [(-100L); 50L; 5L; (-50L); 70L; (-80L); 90L; (-50L); 8000L; 30L; (-90L); (-70L); 80L; (-30L); 10L; (-80L); 90L] true
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 [10L; (-5L); 3L; (-4L); (-1L); 0L; (-6L); (-9L); 3L; (-50L); 4L] true
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 [(-1L); 0L; 1L; 0L; 0L; (-1L); 0L; 0L; 0L; 0L; (-1L)] true
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-5L); (-9L); 3L; 14L; 3L; 0L] true
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 [1L; 1L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-10000L); (-1L); (-1L); (-3L); (-1L); (-1L)] true
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 [1000L; (-1000L); (-2000L); 3000L; (-3000L); 4000L; 5000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); (-9000L); 10000L; (-10000L); 4000L] true
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 [10L; (-4L); 7L; 3L; (-4L); (-1L); 0L; (-9L); 3L] false
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 [1000L; 6000L; 6001L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); (-11L); (-9000L); 10000L; (-10000L); (-8000L)] true
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 [1L; 2L; 3L; 5L; 5L; 6L; (-7L); (-8L); (-9L); (-10L); (-11L); 9000L] false
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 [7L; 3L; (-4L); (-1L); 0L; (-9L); 3L; 14L] false
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 [90L; (-4L); 7L; (-8L); (-4L); (-1L); 0L; (-6L); 3L; 14L; (-1L); (-1L); (-8L)] false
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 [10L; (-5L); 14L; 7L; 3L; (-4L); (-1L); 0L; (-6L); (-9L); 3L; 14L] false
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 [10L; (-5L); 8L; 3L; (-4L); (-1L); 0L; (-6L); (-9L); 3L; (-50L); 3L] false
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 [1L; 2L; 3L; 5L; 7L; 7L; 8L; 9L; 10L; (-9L); (-8L); (-7L); (-6L); (-4L); (-3L); (-2L); (-1L); 8L; 9L; 7L] true
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 [1000L; (-1000L); (-2000L); (-3000L); 4000L; 5000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); (-9000L); 10000L; (-10000L); 4000L] true
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 [0L; 0L; 0L; 0L; 0L; 0L; 1L; 0L] true
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 [0L; 0L; 0L; 0L; 0L; 0L; 0L; 2L; 1L; 1L] true
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 100L; 30L; (-90L); (-70L); 80L; (-30L); (-10L); 10000L; 10L; (-80L); (-80L)] true
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 [10L; (-5L); 3L; (-4L); (-1L); 0L; (-6L); (-9L); 3L; (-50L); 3L; (-4L)] false
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 100L; 30L; (-81L); (-90L); (-70L); 80L; (-30L); (-10L); 10L; (-80L)] true
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 [10L; (-4L); 7L; 2L; (-2L); 3000L; (-6L); (-9L); 3L; 14L] true
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 [(-1L); 1L; 0L; 0L; (-1L); 0L; 0L; 0L; 0L] true
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 [0L; (-1L); 2L; (-2L); 3L; 80L; (-3L); (-2L); 4L; (-4L); 5L; 5L; (-5L); 0L] true
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 [11L; 7L; 3L; 100L; 0L; (-9L); 3L; 3L] false
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 [1L; 2L; 3L; 5L; 7L; 7L; 8L; 9L; 10L; (-9L); (-8L); (-7L); (-6L); (-4L); (-3L); (-2L); (-1L); (-4L); 9L; 7L] true
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 [1L; 2L; 3L; 4L; 5L; 6L; (-7L); (-8L); (-9L); (-10L); (-11L); (-12L); 5L] false
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 [1L; 2L; 3L; 4L; 5L; 7L; 7L; 8L; 9L; 10L; (-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-2L); (-2L); (-1L); (-4L); 1L] true
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 [0L; 6001L; 0L; 0L; 0L; 0L; 0L; 0L; 2L; 1L; 1L; 0L] true
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 [10L; (-5L); 7L; (-4L); (-1L); 0L; (-6L); (-9L); 2L; 14L; (-1L); 14L] false
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 [(-6000L); (-30L); 0L; 100L; 0L; 0L; 0L] true
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 [0L; 0L; 0L; 0L; 0L; 1L; (-80L); 1L; 0L; 0L; 1L] true
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 [1L; 2L; 3L; 5L; 5L; (-8L); 6L; (-7L); (-8L); (-9L); (-10L); (-11L); (-12L); 6L] false
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-5L); (-9L); 3L; 14L; 3L; (-4L)] false
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 [1L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 [(-1L); 0L; 1L; 0L; (-1L); 0L; 0L; 0L; 0L] true
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 [0L; (-1L); 2L; (-2L); 3L; (-1000L); 4L; (-10000L); (-4L); 1L; 4L; (-5L); 14L; 0L; (-2L)] true
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 [10L; (-4L); 7L; 3L; (-4L); (-1L); 0L; (-9L); 3L; 3L] false
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 100L; 30L; (-81L); (-90L); (-70L); 80L; (-30L); (-10L); 10L; (-91L); (-80L); 80L] true
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 [0L; 0L; 0L; 0L; 0L; 100L; 0L; 0L; 2L] true
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 [0L; 1L; (-1L); 2L; (-2L); 3L; (-3L); 4L; (-4L); 5L; (-3L); (-5L)] true
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 [0L; 100L; 0L; 0L] true
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 [1L; 2L; (-5L); (-1L); (-2L); (-4L); (-5L); 6L; 7L; 8L; 9L; (-6L); (-4L)] true
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 [10L; (-5L); (-4L); (-1L); 0L; (-6L); (-9L); 2L; 14L; (-1L); 14L] false
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 [1L; 1L; 2L; 1L; 1L; 1L; 1L; (-1L); (-10000L); (-1L); (-1L); (-3L); (-3L)] true
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 [0L; 0L; 0L; 1L; 0L; 100L; 0L; 0L] true
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 [1L; 1L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); 0L; (-1L); (-1L); (-1L)] true
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 [1L; (-2000L); 2L; 3L; 4L; 5L; 6L; (-7L); (-8L); (-9L); (-10L); (-1L); (-11L); (-12L); 5L] true
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 30L; (-90L); (-70L); 80L; (-10L); 10L; (-80L); 90L] true
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 [(-4L); (-10L); 5L; (-3L); 1L; (-1L)] true
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 [10L; 90L; (-4L); 70L; (-8L); (-4L); 5L; 0L; (-6L); (-9L); 3L; 14L; 0L] true
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 [0L; 1L; (-1L); 2L; (-2L); 3L; (-12L); (-3L); 4L; (-4L); 5L; (-5L); 1L] true
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 [(-1L); 0L; 1L; 0L; 0L; (-1L); 0L; 0L; 0L; 5000L] true
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 100L; 30L; (-81L); (-90L); (-70L); 80L; (-30L); 8L; 10L; (-80L)] true
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 [0L; 0L; 0L; 0L; 0L; 1L; 0L; 0L; 0L; 2L; 0L] true
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 [(-1L); 0L; 0L; (-1L); 0L; 0L; 0L; 0L] true
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 [1L; 2L; (-5L); (-1L); (-2L); (-3L); (-4L); (-5L); 6L; 7L; 9L; (-6L)] true
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 [0L; (-1L); 2L; (-2L); 3L; (-50L); (-4L); (-3L); (-2L); 4L; (-4L); 5L; 5L; (-5L); 0L] true
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; 7L; (-9L); 3L; 14L; 3L; (-1L)] false
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 [10L; (-5L); 7L; 3L; (-4L); 8L; (-1L); 0L; (-9L); (-10L); 3L; 14L; 3L; (-1L)] true
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 [1L; 1L; 2L; 1L; 4000L; 1L; 1L; 1L; (-1L); (-10000L); (-1L); 11L; (-3L); (-3L)] true
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 [10L; 90L; (-4L); 7L; (-8L); (-4L); (-1L); 0L; (-6L); (-9L); 3L; 14L; (-1L); (-1L); (-4L)] false
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 [1000L; 6000L; (-1000L); 2000L; (-2000L); (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); (-11L); (-9000L); 10000L; (-10000L); (-8000L)] true
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 [10L; (-5L); 3L; (-4L); (-1L); 0L; (-6L); (-9L); 3L; 14L; (-30L); 3L] false
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 [(-1L); 1L; 0L; 1L; (-1L); 0L; 0L; 0L; 0L; 1L] true
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 [1L; 2L; 80L; 3L; 5L; 5L; (-8L); 6L; (-7L); (-9L); (-10L); (-11L); (-12L); 6L] false
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 [(-11L); 10L; 3L; (-3L); 1L; (-1L)] true
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 [1L; (-1000L); 2L; 80L; 3L; 5L; 5L; (-8L); 6L; (-7L); (-9L); (-10L); (-11L); (-12L); 6L] false
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 [7L; 3L; (-4L); (-1L); 0L; (-9L); 3L; 14L; 7L] false
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 [100L; (-5L); (-1L); 3L; (-4L); (-1L); 0L; (-6L); (-9L); 3L; 14L; 3L] false
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 [0L; 0L; 0L; 0L; (-1L); 0L; 1L; 0L; 0L; 0L; 2L; 0L] true
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 [1000L; (-1000L); (-2000L); 3000L; (-3000L); 4000L; 5000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-3000L); (-8000L); (-9000L); 10000L; (-10000L); 4000L; (-3000L)] true
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 100L; 30L; (-2000L); 80L; (-30L); 10000L; 2L; 10L; (-80L); (-80L)] true
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 [0L; (-1L); 2L; (-2L); 4L; 80L; (-3L); (-2L); 4L; (-4L); 5L; 5L; (-5L); 3L; 0L] true
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-6L); (-9L); 3L; (-9L); 14L] false
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 [10L; (-5L); 7L; 4L; (-4L); (-1L); 0L; (-9L); 3L] true
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 [(-1L); 0L; (-6000L); 1L; 0L; (-1L); 0L; 1L; 0L; 0L; 0L; 1L; 0L] true
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 [(-100L); 50L; (-50L); 70L; (-80L); 90L; (-50L); 100L; 30L; (-90L); (-70L); 80L; (-30L); (-10L); (-100L); 10L; (-80L); 90L] true
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 [0L; 0L; 0L; 1L; 0L; 100L; 0L; 14L; 0L] true
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; 7L; (-9L); 3L; 14L; 3L; (-1L); (-1L)] false
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 [8L; 0L; 1L; (-1L); 2L; (-2L); 3L; (-3L); 6L; (-4L); 5L; (-5L)] true
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 [3L; 0L; (-7000L); 1L; 0L; 100L; 0L; 0L; 0L] true
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 [0L; (-1L); 2L; (-2L); 3L; (-50L); (-4L); (-3L); (-2L); 4L; 10000L; 5L; 5L; (-5L); 0L] true
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 [10L; (-5L); 3L; (-4L); (-1L); 0L; (-6L); (-9L); 3L; (-50L); 3L; (-1L)] false
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 [1000L; 2999L; (-1000L); (-2000L); 3000L; (-3000L); 4000L; 5000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); (-9000L); 10000L; (-10000L); 4000L] true
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 [1000L; 6000L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L); (-8000L)] true
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 [1L; 1L; 2L; (-5L); (-1L); (-2L); (-4L); (-5L); 6L; 7L; 8L; 9L; (-6L); (-4L)] true
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 [10L; (-5L); 3L; (-4L); (-1L); (-1L); 0L; (-6L); (-9L); 3L; (-50L); 4L] true
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 [1L; 1L; 1L; 1L; 1L; 1L; 1L; 7L; (-9000L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 [(-2L); 0L; (-1L); (-2L); 3L; (-3L); 4L; (-4L); 5L; (-5L); 0L; 0L] true
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 [1L; 1L; 1L; 1L; 1L; 1L; 7L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 [(-2L); 0L; (-1L); (-2L); 3L; (-3L); 4L; (-4L); 5L; 0L; 0L] true
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 [1L; 1L; 2L; 1L; 4000L; 1L; 1L; 1L; (-1L); (-10000L); (-1L); 11L; (-3L); (-3L); 1L] true
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 [(-1L); 0L; 1L; 0L; 0L; (-1L); 0L; 0L; 0L; 0L; (-1L); 0L] true
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 [0L; 11L; 0L; 0L; 0L] true
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; 14L; (-5L); (-9L); 3L; 14L; 3L; (-1L); 0L] true
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 [10L; (-5L); 7L; (-4L); (-1L); 0L; (-5L); (-9L); 3L; 14L; 3L; 0L] true
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 [10L; (-5L); 3L; (-4L); (-1L); 0L; (-6L); (-9L); 3L; (-50L); 3L; 0L] true
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 [100L; (-6000L); (-30L); 0L; 100L; 0L; 0L; 0L] true
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 [0L; 0L; 0L; 0L; 0L; 0L; 1L; 0L; 0L; 0L; 2L; 0L; 0L; 0L] true
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 100L; (-90L); (-70L); 71L; 80L; (-30L); (-10L); 10L; (-80L); 90L] true
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 [1L; 1L; 2L; (-1L); (-2L); (-4L); (-5L); 6L; 7L; 8L; 9L; (-6L); (-4L); 8L; 8L] true
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 [0L; 1L; (-1L); (-3L); 3L; (-3L); 4L; (-4L); 5L; (-5L)] true
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 [(-1L); 0L; 0L; 0L; (-1L); 0L; 0L; 0L; 0L; 0L] true
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 100L; 30L; (-90L); (-70L); 80L; (-30L); (-10L)] true
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 [0L; 0L; 0L; 30L; 0L; 100L; 0L; 0L] true
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 [0L; 1L; (-1L); 2L; (-2L); 3L; (-3L); 4L; (-4L); 5L; (-3L); (-5L); 3L] true
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 30L; (-90L); (-70L); 80L; (-30L); 10L; (-80L); 90L] true
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 [1000L; (-3001L); (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); (-7L); (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L)] true
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 [10L; 90L; (-4L); 70L; (-8L); (-4L); 5L; 0L; (-6L); (-9L); 3L; 7000L; 14L; 0L] true
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 [1L; 1L; 1L; 1L; 1L; 1L; (-1L); (-5000L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 [10L; (-5L); 3L; (-4L); (-1L); 0L; (-6L); (-9L); (-3L); 3L; (-50L); 3L; (-1L); 0L] true
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 [10L; (-5L); 7L; 4L; (-4L); (-1L); 0L; 3L] true
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 [0L; 0L; 0L; 0L; 0L; 0L; 0L] true
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 [10L; (-5L); 7L; 3L; (-4L); (-1L); (-5L); (-9L); 3L; 14L; 3L] false
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-6L); (-9L); 3L; 14L; (-1L); (-9L); (-9L)] false
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 [(-1L); 0L; 0L; (-1L); 0L; 0L; 0L; 0L; 0L] true
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 [8L; 0L; 1L; (-1L); 2L; (-2L); 3L; (-3L); 5L; (-4L); 5L; (-5L)] true
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 [(-100L); 50L; 70L; (-7L); (-80L); 90L; (-50L); 100L; (-90L); (-70L); 71L; 80L; (-30L); (-10L); 10L; (-80L); 90L] true
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 [90L; (-4L); 7L; (-8L); (-4L); (-1L); 0L; 2L; (-6L); 3L; 14L; (-1L); (-1L)] false
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 [1000L; 6000L; 6001L; (-999L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); (-11L); (-9000L); 10000L; (-10000L); (-8000L)] true
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 [10L; (-5L); (-4L); (-1L); 0L; (-6L); (-9L); 2L; 14L; (-1L); 14L; (-6L); (-6L); 0L] true
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 [(-100L); 50L; 70L; (-80L); 90L; 30L; (-50L); 100L; (-90L); (-70L); 80L; (-30L); (-10L); 10L; (-80L); 90L] true
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 [(-5L); 7L; 3L; (-4L); (-1L); 0L; (-5L); (-9L); 3L; 3L; (-4L); 14L] false
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 [0L; 0L; 100L; 0L; 0L; (-7L); 0L] true
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 [0L; (-1L); 2L; (-2L); 3L; (-3L); 4L; (-4L); 5L; 4L; (-6L); 0L] true
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 [1L; 1L; 1L; (-9000L); 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); 0L; (-1L); (-1L); (-1L); 1L] true
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 100L; 30L; (-81L); (-90L); (-70L); 80L; (-30L); (-10L); (-7L); 10L; (-80L)] true
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 [10L; (-5L); 3L; (-4L); (-1L); (-1L); 0L; (-91L); (-9L); 3L; (-50L); 4L] true
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 [(-1L); 0L; 1L; 0L; 0L; (-1L); 0L; 0L; 0L] true
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 [0L; 0L; 0L; 0L; 0L; 0L; 0L; 2L] true
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 100L; 30L; (-80L); (-70L); 80L; (-30L); 10000L; 10L; (-80L)] true
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 100L; (-90L); (-70L); 71L; 80L; (-30L); (-10L); 10L; 90L] true
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 [0L; 1L; (-1L); 2L; (-2L); 3L; (-3L); 6L; (-4L); 5L; (-5L); 5L] true
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 [1L; 1L; 1L; (-9000L); 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); 0L; (-1L); (-1L); (-1L); 1L; 1L] true
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 [10L; 90L; (-4L); 7L; 2L; (-8L); (-4L); (-1L); 0L; (-6L); (-9L); 3L; 14L; (-1L); (-1L); (-4L)] false
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 [(-1L); 2L; (-2L); 3L; (-1000L); 4L; (-10000L); (-4L); 1L; 4L; (-5L); 14L; 0L; (-2L)] true
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 [10L; (-5L); 3L; (-10L); (-1L); 0L; (-6L); (-9L); 3L; (-50L); 3L] true
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 [10L; (-5L); (-4L); (-1L); 0L; (-6L); (-9L); 2L; 14L; (-1L); 14L; (-6L); (-6L); 0L; 14L] true
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 [1L; 2L; 3L; 4L; 5L; 6L; (-8L); (-9L); (-10L); (-11L); (-12L)] false
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 [0L; 0L; (-30L); 1L; 0L; 100L; 0L; 14L; 0L] true
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 [0L; 0L; 0L; 30L; 0L; 100L; 0L; 0L; 100L] true
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 [1L; 1L; 1L; 2L; 1L; 1L; 1L; 1L; 7L; (-9000L); (-1L); (-1L); (-1L); (-1L); (-1L); 3L] true
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 [1000L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); (-4000L); 5000L; (-5000L); 6000L; (-6000L); (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L); (-5000L); (-2000L)] true
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 [(-100L); 50L; 5L; (-50L); 70L; (-80L); 90L; (-50L); 8000L; 30L; (-90L); 51L; (-70L); 80L; (-30L); 10L; (-80L); 90L] true
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 [0L; 0L; 0L; 30L; 0L; 4000L; 7000L; 0L; 0L] true
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 [1L; 1L; (-9000L); 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); 0L; (-1L); (-1L); (-1L); 1L] true
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 [1L; 6L; 1L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 [11L; (-5L); 7L; 3L; 0L; (-9L); 3L] false
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 [10L; (-5L); 4L; (-4L); (-1L); 0L; (-9L); 3L] true
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 [(-1L); 2L; (-2L); 3L; (-1000L); 4L; (-10000L); (-4L); 1L; 4L; (-2L); (-5L); 14L; 0L; (-2L); 3L] true
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 [1L; 1L; 1L; (-1L); 1L; 1L; 1L; (-1L); (-5000L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 834 HEP_OK_TOKEN"
    check 836 [(-3L); (-10L); 5L; (-3L); 1L; (-1L); (-1L)] true
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 [0L; 1L; (-1L); 2L; (-2L); 3L; (-3L); 4L; 5L; (-3L); (-5L); 3L] true
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 [11L; (-5L); 12L; 7L; 3L; (-4L); 0L; (-9L); 3L] false
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 [(-100L); 50L; 30L; 5L; (-50L); 70L; (-80L); 90L; (-50L); 12L; 8000L; 30L; (-90L); 51L; (-70L); 80L; (-30L); 7L; 10L; (-80L); 90L] true
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 [10L; (-10L); 5L; (-5L); 3L; (-3L); 1L; (-1L); (-1L)] true
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 [(-100L); 50L; (-50L); 51L; (-80L); 90L; (-50L); 100L; 30L; (-90L); (-70L); 80L; (-30L); (-10L)] true
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 [10L; (-5L); 1L; 4L; (-4L); (-1L); (-81L); 0L; (-9L); 3L] true
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 [0L; 0L; 0L; 0L; (-1L); 0L; 0L; 0L; 0L; (-1L); 0L] true
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 [10L; (-5L); 3L; (-4L); 0L; (-6L); (-9L); 3L; (-50L); 3L; (-4L)] false
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 [10L; (-5L); 3L; (-4L); (-1L); (-1L); 0L; (-6L); (-9L); 3L; (-50L); 4L; 3L] true
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 [10L; (-5L); (-4L); (-1L); 0L; (-6L); (-9L); 2L; 2L; 14L; (-1L); 14L; (-6L); (-6L); 0L] true
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 [0L; (-1L); 2L; (-3L); 3L; (-3L); 4L; (-4L); 5L; 5L; (-5L); 0L] true
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 [10L; (-5L); 3L; (-5L); (-1L); (-1L); 0L; (-6L); (-9L); 3L; (-50L); 4L; 3L] false
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 [0L; (-1L); 2L; (-2L); 4L; 80L; (-3L); (-2L); (-81L); (-4L); 5L; 4L; 5L; (-5L); 3L; 0L] true
    printfn "ok 849 HEP_OK_TOKEN"
    check 850 [(-100L); (-79L); 50L; 70L; (-80L); 90L; (-50L); 100L; 30L; (-91L); (-70L); 80L; (-30L); (-10L); 10000L; 10L; (-80L)] true
    printfn "ok 850 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 851 [1000L; (-1000L); (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); (-10000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); (-9000L); 10000L; (-10000L)] true
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 [1000L; (-3001L); (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); (-7L); (-7000L); 8000L; (-8001L); 9000L; (-9000L); 10000L; (-10000L)] true
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 [7L; 3L; (-4L); (-1L); 0L; (-9L); 3L] false
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 [0L; 0L; 0L; (-4L); 0L; (-9000L); 1L; 0L; 0L; 0L; 1L; 0L] true
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 [2L; 100L; 0L; 0L; 0L] true
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 [1L; 3L; 5L; 7L; 7L; 8L; 9L; 10L; (-9L); (-8L); (-7L); (-6L); (-4L); (-3L); (-2L); (-1L); (-4L); 9L; 7L] true
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 [10L; (-5L); 3L; (-4L); (-1L); 0L; (-6L); (-9L); (-3L); 3L; (-50L); 3L; (-1L); (-2000L); 0L] true
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 [0L; 0L; 0L; 1L; 0L; 100L; 3000L; 0L; 14L; 0L] true
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 [0L; (-1L); 2L; (-2L); 3L; (-50L); (-3L); (-2L); (-4L); 5L; 5L; (-5L); 0L] true
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 [0L; 0L; 0L; 0L; (-1L); 0L; 1L; (-4000L); 0L; 0L; 0L; 2L; 0L] true
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 [0L; 0L; 51L; 0L; 8000L; 0L; 100L; 0L; 0L] true
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 [10L; (-5L); 7L; 2L; 3000L; (-6L); (-9L); 3L; 14L] false
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 [10L; 5L; (-5L); 3L; (-3L); 1L; (-1L)] true
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; 14L; (-5L); (-9L); 3L; 14L; (-1L); 0L] true
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 [(-6L); 10L; (-5L); 3L; (-4L); (-1L); 0L; (-6L); (-9L); 3L; (-50L); 3L; (-1L)] false
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 [0L; 0L; 0L; 1L; 0L; (-50L); 100L; 0L; 0L] true
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 [1000L; 5L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); (-11L); (-9000L); 10000L; (-10000L); (-8000L)] true
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 [1L; 6001L; 1L; 2L; 1L; 1L; 1L; 1L; 7L; (-9000L); (-1L); (-10000L); (-1L); (-1L); (-1L); (-1L); 3L] true
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 [0L; 0L; (-30L); 14L; 1L; 0L; 100L; 0L; 14L; 0L] true
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 [(-100L); 50L; (-6L); (-80L); 90L; (-50L); 100L; 30L; (-80L); (-70L); 80L; (-30L); (-10L); 10000L; 10L; (-80L); 90L] true
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 [1L; 3L; 3L; 4L; 5L; 6L; (-7L); (-8L); (-9L); (-10L); (-12L); (-12L)] false
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 [10L; (-5L); 7L; 3L; (-4L); 0L; (-5L); (-9L); 3L; 14L; 3L; (-1L)] false
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 [0L; 0L; 0L; 0L; 0L; 0L; 1L; 0L; 0L; 5L; 0L; 2L; 0L; 0L; 0L] true
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 [0L; 1L; (-1L); 2L; (-3L); (-91L); 3L; (-3L); 6L; (-4L); 5L; (-5L)] true
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 [10L; (-5L); (-4L); (-1L); 0L; (-6L); (-9L); 2L; 14L; (-1L); 14L; (-1L)] false
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 [10L; 90L; (-4L); 7L; (-8L); (-4L); (-1L); 0L; (-6L); (-9L); 3L; 2L; 14L; (-1L)] false
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 [0L; 1L; (-5L); (-1L); 2L; (-2L); 14L; 3L; (-3L); 4L; (-4L); 5L; (-5L)] true
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 [10L; (-5L); 3L; (-4L); (-1L); 0L; (-9L); 3L; 14L] false
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 [1000L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; 3000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L); 10000L] true
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 [10L; (-5L); 7L; 4L; (-4L); (-1L); 0L; 3L; 10L] true
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 [(-3L); 11L; (-5L); 12L; 7L; 3L; (-4L); 0L; (-9L); 3L] true
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 [1L; 1L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); 0L; (-81L); (-1L); (-1L); (-1L)] true
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 [1L; 1L; 1L; 1L; (-9L); 1L; 1L; 1L; 7L; (-9000L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 [10L; (-5L); (-4L); (-1L); 0L; (-6L); (-9L); 3L; (-50L); 3L; 0L] true
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 [(-100L); 50L; 70L; (-80L); 90L; 30L; (-90L); (-70L); 80L; 10L; (-80L); 90L; (-70L)] true
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 [0L; 0L; (-4L); 0L; (-9000L); 1L; 0L; 0L; 0L; 1L; 0L] true
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 [10L; (-5L); 7L; 4L; (-4L); (-1L); (-3L); 3L] true
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-9L); 3L; 0L] true
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 [1000L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); (-4000L); (-5000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); 9000L; (-9000L); (-10000L); (-5000L); (-6000L); (-6000L)] true
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 [10L; (-5L); 3L; (-4L); (-1L); 0L; (-6L); 51L; 3L; 14L; (-30L); 3L; (-4L)] false
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 [(-100L); 50L; (-50L); 70L; (-80L); 90L; (-50L); 8000L; 30L; (-90L); (-70L); 80L; (-30L); 10L; (-80L); 90L; 70L] true
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 [3L; 0L; 0L; 1L; 0L; 100L; 0L; 0L; 0L; 1L] true
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 [0L; (-1L); 2L; (-2L); 3L; (-3L); 4L; (-4L); 5L; (-5L); 0L; (-2L); 0L] true
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 [1000L; (-1000L); 2000L; (-1999L); (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L)] true
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 [0L; 0L; 0L; 1L; 5L; 0L; (-50L); 100L; 0L; 0L; 0L] true
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 [(-5000L); 0L; (-1L); 2L; (-2L); 3L; (-3L); 4L; (-4L); 5L; 5L; (-5L); 0L] true
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 [10L; (-5L); 3L; (-4L); (-1L); 0L; (-6L); 51L; 3L; 14L; (-30L); (-4L); (-6L)] false
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 [10L; (-5L); 3L; (-4L); 6001L; 0L; (-6L); (-9L); 3L; 14L; (-30L); 3L; (-6L)] false
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 [10L; (-5L); 3L; (-4L); (-1L); 0L; (-6L); (-9L); (-90L); (-50L); 4L] true
    printfn "ok 899 HEP_OK_TOKEN"
    check 900 [(-1L); 0L; 1L; 0L; 0L; 0L; (-1L); 0L; 0L; 0L; 0L; (-1L); 0L; 0L] true
    printfn "ok 900 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 901 [1000L; 6000L; (-1000L); 2000L; (-2000L); (-8000L); (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); (-7000L); 8000L; (-8000L); 9000L; (-9000L); 10000L; (-10000L); (-8000L)] true
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 [0L; (-9L); 0L; 30L; 0L; 100L; 0L; 0L; 100L] true
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 [1000L; 6000L; (-1000L); 2000L; (-2000L); (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); (-11L); (-9000L); 10000L; 80L; (-10000L); (-8000L)] true
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 [0L; 0L; 0L; 0L; 0L; 0L; 1L; 0L; 0L; 0L; 2L; 0L; 0L; 0L; 0L] true
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 [3L; 0L; 0L; 1L; 0L; 100L; 0L; 0L; 0L; 0L; 0L] true
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 [0L; 0L; 0L; 0L; 0L; 1L; 0L] true
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 [11L; (-1L); 0L; 0L; (-1L); 0L; 0L; 0L; 0L; 0L] true
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 [10L; 90L; (-4L); 7L; (-8L); (-4L); (-1L); 0L; (-6L); (-9L); 3L; 2L; 14L; (-1L); (-4L)] false
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 [10L; (-5L); 4L; (-4L); (-1L); 0L; (-9L)] true
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 [0L; 0L; 100L; 0L; 101L; 0L; 0L; 0L] true
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 [10L; (-5L); 7L; 4L; 3L; 9L; (-1L); 0L; 3L] false
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 [(-100L); 50L; 70L; (-80L); 9000L; (-50L); 100L; 30L; (-82L); (-90L); (-70L); 80L; (-30L); (-10L); (-7L); (-7L); 10L; (-80L); (-70L)] true
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 [1L; 2L; (-5L); (-1L); (-2L); (-3L); (-4L); 7L; 8L; (-5L); 6L; 7L; 8L; 9L; (-6L)] true
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 30L; (-90L); (-70L); 7L; (-10L); (-80L); 90L] true
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 [0L; 0L; 1L; 0L; 100L; 0L; 0L; 0L; 0L] true
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 [(-5L); 10L; (-5L); 3L; (-10L); (-1L); 0L; (-6L); (-9L); 3L; (-50L); 3L; (-5L)] true
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 [1L; 1L; 2L; 1L; 4000L; 3L; 1L; 1L; 1L; (-1L); (-10000L); (-1L); 11L; (-3L); (-3L)] true
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 [0L; (-9000L); (-1L); 2L; (-3L); 3L; (-3L); 4L; (-4L); 5L; 5L; (-5L); 0L] true
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 [1L; 5L; 1L; 2L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); 0L; (-81L); (-1L); (-1L); (-1L)] true
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 [1L; 1L; 1L; 1L; 1L; 1L; 1L; 7L; 80L; (-9000L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 [1L; 2L; (-5L); (-1L); (-2L); (-3L); (-4L); (-5L); 6L; 7L; 8L; 9L; (-6L); 2L; 6L] true
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 [1L; 6001L; (-3000L); (-30L); 1L; 1L; 1L; 1L; 7L; (-9000L); (-1L); (-10000L); (-1L); (-1L); (-1L); (-1L); 3L] true
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 [1L; 3L; 5L; 7L; 7L; 8L; 9L; 10L; (-9L); (-8L); (-7L); (-6L); (-4L); (-3L); (-2L); (-1L); 9000L; 9L; 7L; (-1L)] true
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 [(-3001L); 2L; (-2L); 3L; (-1000L); 4L; (-10000L); (-4L); 1L; 4L; (-5L); 14L; 0L; (-2L)] true
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 [0L; 1L; (-5L); (-1L); 2L; (-2L); 14L; 3L; (-3L); 4L; (-5L); 5L; (-5L)] true
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 30L; (-90L); (-70L); 80L; (-30L); 10L; (-80L); 90L; 30L] true
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 [3L; 0L; 0L; 1L; 0L; 100L; 0L; 0L; 0L; 0L; 1L] true
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 30L; (-90L); 7L; (-10L); (-80L); 90L] true
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 [1000L; 5L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-6000L); 7000L; (-7000L); 8000L; (-8000L); 30L; (-11L); (-9000L); 10000L; (-10000L); (-8000L)] true
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 [1L; 0L; 0L; 0L; 1L; 0L; 100L; 0L; 0L; 0L] true
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 [(-3L); 11L; (-5L); 12L; 7L; 3L; (-4L); 0L; (-9L); 3L; 11L; 3L] true
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-5L); (-9L); 3L; 14L; 3L; (-4L); 3L] false
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 [1L; 6001L; (-3000L); (-30L); 1L; 1L; 1L; 7L; (-9000L); (-1L); (-10000L); (-1L); (-1L); (-1L); (-1L); 3L] true
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 [1000L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); (-4000L); 5000L; (-5000L); 6000L; (-6000L); (-7000L); 8000L; (-8001L); 9000L; (-9000L); 10000L; (-10000L); (-5000L); (-2000L); (-4000L)] true
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 [1000L; (-3001L); (-1000L); 2000L; (-2000L); 3000L; (-3000L); 4000L; (-4000L); 5000L; (-5000L); 6000L; (-9L); (-6000L); (-7L); (-7000L); 8000L; (-8001L); 9000L; (-9000L); 10000L; (-10000L)] true
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 100L; 30L; (-90L); 80L; (-30L); (-10L); (-80L); 90L] true
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 [1L; 1L; 2L; 1L; 1L; (-8001L); 1L; 1L; (-1L); (-1L); (-10000L); (-1L); (-1L); (-3L)] true
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 [1000L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); (-4000L); 5000L; (-5000L); 6000L; (-6000L); (-7000L); 8000L; (-8001L); 9000L; (-9000L); 10000L; (-10000L); (-5000L); (-2000L); (-4000L); 2000L] true
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 [1L; 2L; 3L; 5L; 5L; 6L; (-7L); (-8L); (-9L); (-10L); 9000L; (-7L)] false
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 [10L; (-5L); (-4L); (-1L); 0L; (-6L); (-9L); 2L; 2999L; 14L; (-1L); 14L; (-6L); (-6L); 0L] true
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 [10L; (-5L); 7L; 1000L; (-4L); (-1L); 0L; (-5L); (-9L); 3L; 14L; 3L; 3L] false
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 [(-1L); 0L; 1L; 0L; (-1L); 0L; 0L; 0L; 0L; 0L] true
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 [3L; 0L; 0L; 1L; 0L; 100L; 0L; 0L; 0L; 0L; 0L; 0L] true
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 [(-5L); (-4L); (-1L); 0L; (-6L); (-9L); 2L; 14L; 8000L; 14L; (-6L); (-6L); 0L; (-6L)] true
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 [1L; 1L; (-79L); 1L; (-9000L); 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); 0L; (-1L); (-1L); (-1L); 1L] true
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 30L; (-90L); (-70L); 7L; (-10L); (-80L); 90L; (-80L)] true
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 [7L; (-8L); (-4L); (-1L); 0L; (-6L); 3L; 14L; 2L; (-1L); (-8L)] false
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 [0L; (-3001L); 0L; 100L; 0L; 101L; 0L; 0L; 0L] true
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 [7L; 3L; (-4L); (-2L); 0L; (-9L); 3L; 14L; 7L] false
    printfn "ok 949 HEP_OK_TOKEN"
    check 950 [(-100L); 50L; 5L; (-50L); 70L; (-80L); 90L; (-50L); 8000L; 30L; (-90L); (-70L); 80L; 101L; 10L; (-80L); 90L] true
    printfn "ok 950 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 951 [1L; 2L; 3L; 4L; 5L; (-6000L); (-7L); (-8L); (-9L); (-10L); (-11L); (-12L)] false
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 [1L; 6001L; 1L; 2L; 1L; 1L; 1L; 1L; 7L; (-9000L); (-1L); (-10000L); (-1L); (-1L); (-1L); (-1L); 3L; (-10000L)] true
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 [(-100L); (-81L); 50L; (-50L); 51L; (-80L); 90L; (-50L); 100L; 30L; (-90L); (-70L); 80L; (-30L); (-10L)] true
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 [0L; 0L; 0L; 0L; 0L; 0L; 0L; 2L; (-1L); (-1L)] true
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 [1L; 3L; 3L; 4L; 5L; 6L; (-7L); (-8L); (-9L); (-10L); (-12L); (-12L); 5L] false
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 [1000L; (-1000L); 2000L; (-2000L); 3000L; (-3000L); (-4000L); 5000L; (-5000L); 6000L; (-6000L); 8001L; (-6001L); 7000L; (-7000L); 8000L; (-8000L); 9000L; (-9000L); 11L; (-10000L); (-5000L)] true
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 [10L; (-5L); 7L; 3L; (-4L); (-1L); 0L; (-5L); (-9L); 3L; 14L; 3L; (-1L); 10L] false
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 [(-12L); (-5L); 7L; 3L; (-4L); (-9L); 3L] false
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 [(-100L); 50L; 70L; (-80L); 90L; (-50L); 100L; (-90L); (-70L); 71L; (-91L); (-30L); (-10L); 10L; (-80L); 90L] true
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 [1L; 1L; (-82L); 1L; 1L; 1L; 1L; (-1L); (-5000L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 [0L; 1L; (-1L); 2L; (-2L); 3L; (-3L); 4L; (-4L); 5L; (-3L); (-5L); (-2L)] true
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 [10L; (-5L); (-80L); 3L; (-4L); (-1L); 0L; (-5L); (-9L); 3L; 14L; 3L; (-4L)] false
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 [3L; (-4L); 0L; 0L; (-9L); 3L] true
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 [1L; 1L; 1L; 1L; 1L; 1L; 1L; (-1L); 70L; (-1L); (-1L); (-1L); (-1L); (-1L); (-1L); 1L; (-1L)] true
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 [0L; 0L; 0L; 0L; 4000L; 7000L; 0L; 0L] true
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 [7L; 3L; (-4L); (-1L); 7L; 0L; 14L] false
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 [(-100L); 50L; 70L; (-80L); 90L; (-50L); (-7L); (-90L); (-70L); 80L; (-10L); 10L; (-80L); 90L] true
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 [0L; 0L; 0L; 1L; 0L; (-2L); 3000L; 0L; 14L; 0L] true
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 [0L; 0L; 1L; 0L; 100L; 0L; 0L; 0L; 0L; 0L] true
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 [1L; 1L; 1L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); (-1L); 0L; (-81L); (-1L); (-1L); (-1L); 1L] true
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 [10L; (-5L); (-4L); (-1L); 0L; (-6L); (-9L); 3L; (-50L); 3L; 0L; 3L; 3L] true
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 [10L; 90L; (-4L); 70L; (-8L); (-4L); 5L; 0L; (-6L); (-9L); 3L; 7000L; 14L; 0L; 0L] true
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 [(-2L); (-2L); 0L; (-1L); 2L; (-2L); 3L; (-3L); 4L; (-4L); 5L; (-5L); (-2L); 0L] true
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 [10L; (-5L); 3L; (-4L); 0L; 51L; 3L; (-30L); (-4L); (-30L); (-6L)] false
    printfn "ok 974 HEP_OK_TOKEN"
    check 975 [10L; (-5L); (-4L); (-1L); 0L; (-6L); (-9L); 2L; 2L; 14L; (-1L); (-6L); (-6L); 0L] true
    printfn "ok 975 HEP_OK_TOKEN"
    check 976 [1L; 1L; 2L; 1L; 1L; 1L; 1L; (-1L); (-12L); (-1L); (-10000L); (-1L); (-1L); (-3L); (-3L)] true
    printfn "ok 976 HEP_OK_TOKEN"
    check 977 [(-100L); 50L; 70L; (-80L); 90L; (-80L); (-50L); 30L; (-90L); (-70L); 80L; (-30L); 10L; (-80L); 90L] true
    printfn "ok 977 HEP_OK_TOKEN"
    check 978 [1L; 5L; 1L; 2L; 1L; 1L; 1L; 1L; (-1L); (-1L); (-1L); 0L; (-81L); (-1L); (-1L); (-1L); (-1L)] true
    printfn "ok 978 HEP_OK_TOKEN"
    check 979 [1L; 1L; 2L; (-5L); (-1L); (-2L); (-4L); (-5L); 6L; 7L; 8L; 9L; (-6L); (-4L); (-1L)] true
    printfn "ok 979 HEP_OK_TOKEN"
    check 980 [8L; 0L; 1L; (-1L); 2L; (-2L); 3L; (-3L); 5L; (-4L); 5L; (-5L); 1L] true
    printfn "ok 980 HEP_OK_TOKEN"
    check 981 [(-100L); 50L; 70L; (-80L); 91L; 30L; (-50L); 100L; (-90L); (-70L); 80L; (-30L); (-10L); 10L; (-80L); 90L] true
    printfn "ok 981 HEP_OK_TOKEN"
    check 982 [10L; 90L; (-4L); 7L; (-8L); (-4L); (-1L); 0L; (-6L); (-9L); 3L; 2L; 14L; (-1L); (-4L); (-4L)] false
    printfn "ok 982 HEP_OK_TOKEN"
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
    chunk0017 ()
    chunk0018 ()
    chunk0019 ()
    printfn "OK"
    0
