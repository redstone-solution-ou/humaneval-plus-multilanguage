module Test

open System
open Solution

let check (c: int) (numbers: int64 list) (expected: bool) : unit =
    let actual = triplesSumToZero numbers
    if actual <> expected then
        failwithf "case %d: got %b, expected %b" c actual expected

let chunk0000 () =
    check 0 [1L; 3L; 5L; 0L] false
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 [1L; 3L; 5L; (-1L)] false
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 [1L; 3L; (-2L); 1L] true
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 [1L; 2L; 3L; 7L] false
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 [1L; 2L; 5L; 7L] false
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 [2L; 4L; (-5L); 3L; 9L; 7L] true
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 [1L] false
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 [1L; 3L; 5L; (-100L)] false
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 [100L; 3L; 5L; (-100L)] false
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 [0L; 0L; 0L] true
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 [1L; 1L; (-2L); (-2L)] true
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 [2L; 3L; (-5L); 0L; 1L; (-1L)] true
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 [5L; (-5L); 10L; 0L; (-10L)] true
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 [1L; 2L; (-3L); (-4L); 5L; 6L] true
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 [1L; 1L; 1L; (-2L); (-2L); (-2L)] true
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 [1L; 2L; 3L; (-6L); 7L; 0L; (-1L)] true
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 [1L; (-1L); 0L; 0L; 2L; (-2L)] true
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 [10L; (-20L); 30L; (-40L); 50L; (-60L)] true
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 [1L; 2L; 3L; 4L; 5L; (-9L)] true
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 [0L; 1L; 0L; 0L] true
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 [1L; 2L; 3L; (-6L); 7L; (-1L)] true
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 [(-2L); (-2L)] false
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 [5L; (-5L); (-60L); 0L; (-10L)] true
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 [(-2L); (-1L)] false
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 [2L; 3L; (-5L); 0L; 4L; 1L; (-1L)] true
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 [1L; (-2L); (-4L)] false
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 [(-2L)] false
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 [10L; (-20L); 30L; (-40L); 50L; 30L; (-60L)] true
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 [1L; 3L; (-5L); 1L; (-1L); 2L] true
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 [1L; 2L; 3L; (-6L); 7L; 0L; (-6L); (-1L)] true
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 [1L; (-2L); (-2L); 1L] true
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 [2L; 3L; (-10L); (-5L); 0L; 4L; 1L; (-1L)] true
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 [(-1L); (-2L); 1L] false
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 [1L; 2L; 3L; 4L; 5L; 2L; 4L] false
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 [1L; 1L; 2L; 3L; 4L; 5L; (-9L); 1L] true
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 [1L; 1L; 2L; 3L; 4L; 5L; (-9L); 1L; 1L] true
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 [1L; 2L; 3L; 7L; (-1L)] false
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 [1L; 2L; 3L; (-6L); 7L; 0L; (-1L); 2L] true
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 [1L; 2L; 3L; 4L; 5L; 4L] false
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 [5L] false
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 [2L; 3L; 7L; 1L] false
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 [1L; 1L; 2L; 3L; 4L; 5L; (-9L); 1L; 1L; 1L] true
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 [1L; 2L; 3L; (-6L); 4L; 7L; 0L; (-1L); 2L] true
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 [1L; 2L; 4L; 5L; (-9L); 3L] true
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 [2L; 3L; (-10L); (-5L); 1L; 4L; 1L; (-1L)] true
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 [7L; (-2L); (-4L)] false
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 [(-2L); (-10L); 0L; (-2L)] false
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 [5L; 5L; 5L] false
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 [1L; 1L; 3L; 4L; 5L; (-9L); 1L; 1L] true
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 [1L; 1L; (-2L); 0L; (-2L)] true
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 [10L; (-20L); 30L; (-20L); 6L; (-40L); 50L; (-60L); (-60L); 10L] true
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 [(-2L); 30L; 0L; (-2L)] false
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 [1L; 2L; 3L; (-6L); 7L; 0L; (-6L); (-1L); 7L] true
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 [1L; 2L; 3L; (-6L); 7L; 0L; (-6L); (-1L); 7L; 1L] true
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 [1L; 1L; 2L; 3L; 4L; 4L; (-9L); 1L] false
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 [2L; 3L; (-10L); (-5L); 1L; 4L; 1L; (-1L); 3L] true
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 [1L; 2L; 3L; 4L; 5L; 2L; 4L; 5L; 5L] false
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 [1L; 1L; (-1L); 1L; (-2L)] true
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 [1L; 2L; 3L; (-6L); 7L; 0L; 6L; (-1L); 2L] true
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 [10L; (-20L); 30L; (-20L); 6L; (-40L); 50L; (-60L); 10L; (-40L)] true
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 [1L; 1L; (-2L); (-3L)] true
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 [1L; 2L; 3L; 4L; (-9L); 4L; 2L] false
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 [1L; 1L; 1L; (-2L); (-2L); (-2L); 1L] true
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 [1L; 2L; 3L; (-6L); 7L; 0L; (-6L); (-1L); 7L; 1L; (-1L); (-6L)] true
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 [(-2L); 1L; 2L; 3L; 4L; 5L; (-9L); 1L] true
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 [1L; 2L; 3L; (-6L); 0L; (-1L)] true
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 [(-1L); (-2L); 1L; 1L] true
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 [1L; 2L; (-3L); (-4L); 6L; 6L] true
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 [2L; 3L; 7L; 7L; 1L] false
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 [10L; (-20L); 30L; (-40L); 50L; (-60L); 30L] true
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 [1L; 2L; 3L; (-6L); 7L; 0L; (-1L); 2L; 1L] true
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 [2L; 3L; (-6L); 0L; 0L] false
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 [1L; 2L; (-3L); 2L; 6L; 6L] true
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 [1L; 2L; 3L; 7L; (-1L); 3L] false
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 [1L; 1L; (-3L)] false
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 [10L; (-20L); 30L; (-40L); 50L; 30L; (-60L); 30L] true
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 [1L; 2L; 3L; (-6L); 7L; 0L; (-6L); 2L; (-1L); 7L; 1L; (-1L); (-6L)] true
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 [2L; 3L; (-5L); 0L; 4L; 0L; 1L; 2L; (-1L)] true
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 [1L; 4L; 2L; 3L; (-1L); 4L; 5L; 2L; 4L] false
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 [1L; 2L; 3L; (-6L); 7L; 5L; (-1L)] true
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 [1L; 6L; 3L; (-6L); 7L; 0L; (-6L); (-1L); 7L; 1L; (-1L); (-6L)] true
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 [10L; (-20L); 30L; (-39L); 31L; 50L; 30L; (-60L)] true
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 [2L; 3L; (-5L); 0L; 3L; 0L; 1L; 2L; (-1L)] true
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 [1L; 2L; 31L; (-6L); 7L; 0L; (-1L); 2L; 1L; 3L] true
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 [0L; 2L; 3L; (-6L); (-10L); 0L; (-1L); 2L; 1L; 1L] true
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 [1L; 2L; 3L; (-6L); 7L; 0L; (-6L); (-1L); 7L; (-6L)] true
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 [10L; (-20L); 29L; (-20L); 6L; (-40L); 50L; (-60L); 10L; (-40L)] true
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 [2L; 3L; 50L; 0L; 3L; 0L; 4L; 2L; (-1L); 2L] false
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 [1L; 2L; 3L; (-6L); (-6L); 7L; (-6L); (-1L)] true
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 [2L; 5L; 3L; (-10L); (-5L); 0L; 4L; 1L; (-1L)] true
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 [(-10L); 1L; 1L; 2L; 3L; 4L; 5L; 5L; (-9L); 1L] true
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 [0L; 1L; (-2L); (-3L)] false
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 [1L; 2L; 3L; (-6L); 7L; 5L; (-1L); 5L] true
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 [1L; 2L; 3L; (-6L); 7L; 5L; (-1L); 5L; 1L] true
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 [1L; 2L; 3L; 2L; 5L; 4L] false
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 [2L; 3L; (-5L); 0L; (-3L); 4L; 1L; (-1L)] true
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 [(-3L); (-2L)] false
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 [10L; (-19L); 30L; (-40L); 50L; 30L; (-60L)] true
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 [1L; 1L; (-1L); 6L; 1L; (-1L)] false
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 [0L; 2L; 3L; (-6L); (-10L); 0L; (-1L); 2L; 1L; 1L; (-1L)] true
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 [1L; 1L; (-1L); 6L; 1L; (-1L); 1L] false
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 [1L; 1L; (-6L); 6L; 1L; (-1L); 1L] false
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 [10L; (-20L); 30L; (-20L); 6L; (-40L); 50L; (-60L); (-60L)] true
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 [1L; 2L; 3L; (-6L); 7L; 0L; (-6L); (-1L); 7L; (-1L)] true
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 [1L; 2L; (-3L); (-4L); 5L; 6L; (-4L)] true
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 [(-1L)] false
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 [0L; 0L; 0L; 0L; 0L; 0L; 0L; 0L; 0L] true
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 [1L; 2L; 3L; 4L; (-5L); (-6L); (-10L); 7L] true
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 [11L; 12L; 13L; 14L; (-2L); (-3L); (-4L); (-8L)] true
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 [100L; (-200L); 300L; (-400L); (-1L); 2L; (-3L); 4L] true
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; 9L] true
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 [0L; 1L; 2L; 3L; 4L; 5L; (-10L); (-20L); (-30L); 10L; 20L; 30L] true
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 [1L; 2L; (-3L); (-4L); 5L; 6L; (-7L); (-8L); 9L; 10L; (-11L); (-12L)] true
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 [100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L] true
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-15L)] true
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L] true
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L)] true
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 [(-401L); 100L; (-200L); 300L; (-400L); (-1L); 2L; (-3L); 4L] true
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; 7L] true
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; 7L; (-10L)] true
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 [1L; 2L; 3L; 4L; 5L; 6L; 7L; (-15L); 8L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-15L)] true
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; 9L; 7L; 7L; 14L] true
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 [1L; 2L; 3L; 4L; (-11L); 5L; 6L; 7L; (-15L); 14L; 8L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-15L); 7L] true
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 [1L; 2L; 3L; 4L; (-11L); 5L; 6L; 7L; (-15L); 14L; 8L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-15L); 7L; 2L] true
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); (-3L); 1000L; (-50L); 75L] true
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 [1L; 2L; 3L; 4L; (-5L); (-6L); 7L] true
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 [1L; 2L; (-3L); (-4L); 5L; 6L; (-7L); (-8L); 9L; 10L; (-12L)] true
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 [1L; 3L; 4L; (-11L); 5L; 6L; 7L; (-15L); 14L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-15L); 7L; 2L; 14L] true
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 [25L; 8L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; 7L] false
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 [1L; 2L; 3L; 4L; 5L; 6L; 7L; (-15L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L)] true
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 [1L; 3L; 4L; 12L; (-11L); 5L; 6L; 7L; (-15L); 14L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-15L); 7L; 2L; 14L] true
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; (-4L); 9L; 14L; 7L] true
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L] true
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 [25L; 8L; (-5L); 33L; (-6L); 14L; 9L; 14L; 7L; (-5L)] false
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 [25L; (-20L); 8L; 7L; 33L; (-6L); 14L; 9L; 7L; 7L] false
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 [(-401L); 100L; (-200L); 300L; (-400L); 11L; (-199L); (-3L); 4L] true
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 [1L; 2L; 3L; (-800L); 4L; 5L; 6L; 7L; (-15L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L)] true
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 [(-20L); 8L; 7L; 33L; (-6L); 14L; 9L; 7L; 7L] false
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 [25L; 8L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; 7L; 14L] false
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 [25L; (-14L); (-5L); 33L; (-6L); 14L; 14L; 7L; (-5L)] false
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 [(-5L); 8L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-90L); 14L] false
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 [1L; 2L; 3L; 4L; (-5L); (-6L); (-15L); (-10L); 7L] true
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 [1L; 2L; 8L; 3L; 4L; 5L; 6L; 8L; 9L; 10L; (-12L); (-13L); (-14L); (-15L)] true
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 [25L; (-20L); 7L; (-5L); 11L; 33L; (-6L); 14L; 9L; 14L; 7L; 8L] true
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 [25L; (-20L); 7L; (-5L); 11L; 33L; (-6L); 14L; 9L; 14L; 7L; 8L; 14L] true
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; (-12L); 10L; (-12L); (-11L); (-12L); (-13L); (-14L); (-15L); 7L] true
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 [1L; 2L; 3L; (-800L); (-15L); 4L; 5L; 6L; 7L; (-15L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L)] true
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 [25L; 33L; (-20L); 7L; (-5L); 11L; 33L; (-6L); 14L; 9L; 14L; 7L; 8L] true
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 [(-20L); 8L; 7L; 33L; (-7L); (-6L); 14L; 9L; 7L; 7L] false
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 [(-20L); 8L; (-20L); 7L; 33L; (-6L); 14L; 8L; 7L; 7L] false
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 [1L; 1L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L)] true
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 [7L; 25L; (-5L); (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; 7L; (-10L)] true
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-70L); (-800L); (-900L); (-3L); 1000L; (-50L); 75L; 700L] true
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 [1L; 2L; (-3L); (-8L); (-4L); 5L; 6L; (-7L); (-8L); 9L; (-12L); (-8L)] true
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 [(-20L); 8L; 7L; 33L; (-7L); (-6L); 13L; 9L; 7L; 7L; 33L] true
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 [1L; 2L; (-3L); 5L; 6L; (-7L); (-8L); 9L; 10L; (-11L); (-12L)] true
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-70L); (-800L); (-900L); (-3L); 1000L; (-50L); 75L; 700L; (-60L)] true
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 [1L; 2L; (-3L); 5L; 6L; (-8L); 9L; 10L; (-11L); (-12L)] true
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; (-4L); 9L; 14L; 7L; 25L; 7L] true
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 [(-20L); 8L; (-21L); 7L; 33L; (-6L); 14L; 14L; 7L; 7L] true
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-20L); (-70L); (-80L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 3L; (-800L); (-900L); 1000L; (-50L); 75L] true
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 [1L; 2L; 3L; 4L; (-5L); (-6L); 3L; (-15L); (-10L); 7L] true
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 [1L; 2L; 3L; 4L; (-5L); (-6L); 3L; (-15L); 7L] true
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 [(-401L); 100L; (-200L); 300L; (-400L); 11L; (-199L); (-3L); 3L] true
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 [25L; (-20L); 7L; (-5L); 33L; 33L; (-6L); 14L; 9L; 14L; 7L; 8L] true
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 [(-20L); 8L; 7L; 33L; (-7L); (-6L); 13L; 9L; 7L; 7L; 9L] true
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 [2L; (-3L); (-4L); 5L; 6L; (-7L); (-8L); 9L; 10L; (-12L)] true
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 [1L; 2L; 8L; 3L; 4L; 5L; (-2L); 6L; 8L; 9L; 10L; (-12L); (-13L); (-14L); (-15L)] true
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 [12L; 13L; 14L; (-2L); (-3L); (-4L); (-8L)] true
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 [(-600L); (-20L); 8L; (-20L); 7L; 33L; (-6L); 14L; 9L; 7L; 7L] false
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 [2L; (-3L); (-4L); 5L; 6L; (-7L); (-8L); 9L; 10L; (-12L); 5L] true
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 [25L; 32L; (-20L); 7L; (-5L); 33L; 33L; (-6L); 14L; 9L; 14L; 7L; 8L] true
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 [2L; (-2L); (-4L); 5L; 6L; (-7L); (-8L); (-6L); 9L; 10L; (-12L); (-3L)] true
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 [1L; 2L; 3L; 4L; 5L; 6L; 8L; 9L; 10L; (-12L); (-13L); (-14L); (-15L); 3L] true
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 [25L; 33L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; 7L; 8L; (-6L)] false
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 [10L; 20L; 30L; 32L; (-40L); (-50L); (-60L); (-20L); (-70L); (-80L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 3L; (-800L); (-900L); 1000L; (-50L); 75L] true
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 [11L; 6L; 12L; 13L; 14L; (-2L); (-3L); (-4L); 0L; (-8L)] true
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 [25L; 8L; 8L; (-5L); 33L; (-6L); 14L; 9L; 7L; (-5L)] false
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 [2L; 3L; 4L; (-5L); (-6L); (-15L); (-10L); 7L; (-5L)] true
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 [1L; 2L; (-3L); 5L; (-50L); 6L; (-8L); 9L; 10L; (-11L); (-12L)] true
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 [(-20L); 8L; (-20L); (-200L); 33L; (-6L); 14L; 8L; 7L; 7L; (-20L)] false
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 [25L; 33L; (-20L); 7L; (-5L); 11L; 33L; (-6L); 14L; 9L; 14L; 7L; 33L; 8L] true
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 [25L; (-20L); 8L; 8L; 7L; (-5L); 33L; (-6L); 14L; (-4L); 9L; 14L; 7L] true
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 [11L; 12L; 13L; 14L; (-3L); (-9L); (-4L); (-8L); (-4L)] true
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 [1L; 2L; 3L; 4L; (-11L); 5L; 6L; 7L; (-15L); 14L; 8L; 9L; 10L; 3L; (-11L); (-12L); (-13L); (-14L); (-15L); 7L; 2L] true
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-91L); 100L; 200L; 1000L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L] true
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 [0L; 2L; 3L; 4L; 5L; (-10L); (-20L); (-30L); 10L; 20L; 30L; 5L] true
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L; 200L; 20L] true
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 [10L; 20L; 30L; (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L] true
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 [1L; 2L; (-3L); (-4L); 5L; (-7L); (-8L); 9L; 10L; (-11L); (-12L); 2L] true
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L; 700L] true
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 [1L; 2L; 3L; 3L; 5L; 6L; 7L; (-15L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L)] true
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 [25L; (-20L); 8L; 8L; 7L; (-5L); 33L; (-4L); 9L; 14L; 7L] true
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 [(-21L); (-20L); 8L; 7L; 33L; (-7L); (-6L); 13L; 9L; 7L; 7L; 9L] true
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 [10L; 20L; 30L; (-40L); 75L; (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L; (-800L); 1000L] true
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; (-12L); 10L; (-12L); (-4L); (-11L); (-12L); (-13L); (-14L); (-15L); 7L] true
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 [25L; 8L; 8L; (-5L); 33L; (-6L); 14L; 7L; (-5L)] false
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 [1L; 2L; (-3L); (-4L); 5L; (-7L); (-8L); 9L; 10L; (-11L); (-12L)] true
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 [1L; 2L; (-3L); (-4L); 5L; 6L; (-7L); (-8L); 9L; 10L; 7L; (-12L); 2L] true
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 [25L; 8L; (-5L); 5L; 14L; 9L; 7L; (-5L)] false
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 [(-20L); 8L; (-20L); 7L; 33L; (-6L); 14L; 8L; 200L; 7L] false
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L; (-70L)] true
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 [1L; 2L; (-3L); (-4L); 5L; (-8L); (-8L); 9L; 10L; (-11L); (-12L); 2L; (-8L)] true
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 [1L; 2L; (-3L); (-4L); 5L; 6L; 1000L; (-8L); 9L; 10L; 7L; (-12L); 2L] true
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 [1L; 2L; (-3L); (-4L); 5L; 6L; (-8L); 9L; 10L; (-11L); (-11L); 6L] true
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 [1L; (-3L); (-4L); 5L; 6L; 1000L; (-8L); 9L; 10L; 7L; (-12L); 2L; 10L; 6L] true
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 [(-800L); 1L; 2L; 3L; (-800L); (-15L); 4L; 5L; 6L; 7L; (-15L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L)] true
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 [1L; 2L; 3L; 4L; (-11L); 5L; 6L; 7L; (-15L); 8L; 9L; 10L; (-11L); (-12L); (-91L); (-14L); (-15L); 7L] true
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 [100L; (-200L); 300L; (-400L); (-1L); 2L; (-3L); 4L; 4L] true
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 [100L; (-200L); 300L; (-400L); (-1L); 2L; (-3L); 4L; (-200L)] true
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 [(-600L); (-21L); 8L; (-20L); 7L; 33L; (-6L); 14L; 9L; 7L; 7L] true
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 [(-401L); (-5L); 100L; (-200L); (-400L); (-1L); 2L; (-3L); 4L] true
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 [12L; (-11L); 13L; 14L; (-2L); (-3L); (-4L); (-8L)] true
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 [1L; 2L; 3L; 4L; (-5L); (-6L); (-60L); 3L; (-15L); 7L; 3L] true
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 [25L; (-20L); 7L; (-5L); 33L; 33L; (-6L); 14L; 9L; 14L; 6L; 8L] true
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 [1L; 2L; 8L; 10L; 3L; 4L; 5L; 6L; 9L; 10L; (-12L); (-13L); (-14L); (-15L)] true
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 [1L; 2L; 3L; 1L; 4L; 5L; 6L; 7L; 8L; (-12L); 10L; (-12L); (-11L); (-12L); (-13L); (-14L); (-15L); 7L] true
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 [25L; (-20L); 8L; 8L; 33L; (-6L); 14L; 9L; 7L; 26L; 7L] true
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 [(-20L); 8L; (-20L); (-200L); 33L; (-6L); 4L; 14L; 8L; 7L; 7L; (-20L)] false
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 999L; 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-70L); (-800L); (-900L); (-3L); 1000L; (-50L); 75L; 700L] true
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-91L); 100L; 200L; 1000L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L; 30L; (-91L)] true
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 [25L; (-20L); 8L; (-5L); 33L; (-6L); 14L; 9L; 7L; 7L; 14L] true
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 [25L; (-20L); 8L; 7L; 33L; (-6L); 14L; (-7L); 7L; 7L] false
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 [1L; 2L; 3L; 4L; (-5L); (-6L); 7L; (-5L)] true
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 [25L; 8L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; 3L] false
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-500L); (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L; 200L; 20L] true
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 [2L; (-2L); (-4L); (-80L); 6L; (-7L); (-8L); (-6L); 9L; 10L; (-12L); (-3L); 6L] true
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 [12L; 13L; 14L; (-2L); (-3L); (-4L); (-8L); 12L] true
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 [25L; (-20L); 8L; 8L; 33L; (-6L); 14L; 10L; 7L; 26L; 7L] true
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 [1L; 2L; (-3L); (-4L); 5L; (-7L); (-8L); 9L; 10L; (-11L); (-12L); (-12L)] true
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 [0L; 0L; 100L; 0L; 0L; 12L; 0L; 0L; 0L; 0L; 0L; 100L] true
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 [25L; 8L; 700L; (-5L); 33L; (-6L); 14L; 10L; 14L; 7L] false
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 [25L; 32L; 7L; (-5L); 33L; 33L; (-6L); 14L; 9L; 14L; 7L; 8L] false
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 [(-401L); 100L; (-199L); 300L; (-400L); (-1L); 2L; (-3L); 4L] true
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 [(-5L); 8L; 7L; (-5L); 33L; (-7L); 14L; 9L; 14L; (-90L); 14L] false
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 [1L; 2L; 3L; 4L; (-5L); (-6L); 3L; (-15L); 7L; (-5L)] true
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 [25L; (-20L); 8L; 6L; (-5L); 33L; (-6L); 14L; 9L; 14L; 7L] true
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 [1L; 2L; 3L; (-15L); 4L; 7L; (-15L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L)] true
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 [(-20L); 8L; (-20L); (-200L); 33L; (-6L); 4L; 14L; 8L; 7L; 7L; (-20L); 33L] false
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 [1L; 2L; 3L; 4L; (-5L); (-5L); (-6L); 7L] true
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 [0L; 2L; 3L; 4L; (-800L); (-20L); (-30L); 10L; 20L; 30L; 5L] true
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 [25L; (-20L); 7L; (-5L); 11L; 33L; (-6L); 32L; 14L; 7L; 8L; 11L; 14L; 32L] true
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 [1L; 2L; 3L; 4L; (-5L); (-6L); (-60L); 3L; (-15L); 7L; 3L; (-60L)] true
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 [10L; 20L; 30L; (-40L); 75L; (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L; (-8L); 1000L] true
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; 7L; (-10L); (-10L)] true
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 8L; 14L; 9L; 14L; 7L; (-10L)] true
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 [1L; 2L; 3L; 4L; (-5L); (-6L); (-15L); 7L] true
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 [1L; 2L; 3L; 4L; (-11L); 6L; 7L; (-15L); 2L; 14L; 8L; 9L; 10L; (-11L); (-12L); (-14L); (-15L); 7L] true
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 [1L; 1L; 3L; 4L; 5L; 6L; 7L; 8L; 30L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L)] true
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 [25L; (-20L); 8L; 8L; 7L; (-5L); 33L; (-4L); 9L; 14L; 7L; 14L] true
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 [(-20L); 8L; 7L; 33L; (-7L); (-6L); 13L; 9L; 7L; 7L; 9L; 9L] true
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L; (-900L)] true
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 [25L; 8L; 8L; (-5L); 33L; (-6L); 14L; 25L; 9L; 7L; (-5L)] false
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 [1L; 2L; (-13L); 3L; (-800L); (-15L); 4L; 5L; 6L; 7L; (-15L); (-14L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L)] true
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 [11L; 12L; 13L; 14L; (-3L); (-9L); (-4L); (-8L)] true
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 [1L; 2L; 3L; 4L; (-6L); (-14L); 7L] true
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 [11L; 6L; 12L; 13L; 14L; (-2L); (-3L); (-4L); 0L; (-8L); 6L] true
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 [(-800L); 1L; 2L; 3L; (-800L); (-15L); 4L; 5L; 6L; 7L; (-15L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); 6L; (-11L)] true
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 [25L; (-20L); 7L; (-5L); 11L; 33L; (-6L); 14L; 9L; 14L; 7L; 8L; 8L] true
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 [1L; 3L; (-3L); (-4L); 5L; 6L; (-8L); (-15L); 9L; 10L; (-11L); (-11L); 6L] true
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 [1L; 2L; 3L; 4L; (-5L); (-16L); (-6L); (-60L); 3L; (-15L); 7L; 3L; (-60L)] true
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 [1L; 3L; 4L; 12L; (-11L); 5L; 6L; 7L; (-15L); 14L; 9L; 10L; (-11L); (-12L); (-13L); (-15L); 7L; 2L; 14L] true
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 [25L; (-20L); 7L; (-5L); 33L; 33L; (-6L); 14L; 9L; 14L; 7L; 8L; 14L] true
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 [(-20L); 8L; 7L; 33L; (-7L); (-6L); 13L; 9L; 7L; 9L] true
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 [11L; 12L; 13L; (-30L); (-3L); (-9L); (-4L)] true
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 [25L; 8L; 8L; (-5L); 33L; (-6L); 14L; 9L; 7L; (-5L); (-5L)] false
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 [1L; (-3L); 4L; 5L; 6L; 9L; 10L; (-11L); (-11L); 3L; 6L] true
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 [1L; 2L; 8L; 3L; 4L; 5L; (-2L); 6L; 8L; 9L; 10L; (-12L); (-13L); (-14L); 5L; (-15L); 8L] true
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 [0L; 1L; 2L; 3L; 4L; 5L; (-10L); (-6L); (-20L); (-30L); 10L; 20L; 30L] true
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 [1L; 2L; (-3L); (-4L); 5L; (-6L); 75L; (-7L); (-8L); 9L; 10L; (-13L); (-11L); (-12L); 2L] true
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 [1L; 2L; 3L; 4L; 5L; 6L; 8L; 10L; (-12L); (-13L); (-14L); (-15L); 3L] true
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 [1L; 2L; (-3L); 5L; (-50L); 6L; (-8L); 9L; 10L; (-11L)] true
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 [(-20L); 8L; (-20L); 7L; 33L; (-6L); 14L; 8L; 1000L; 7L] false
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 [2L; (-2L); (-4L); (-80L); 6L; (-7L); (-8L); (-6L); 9L; 10L; (-12L); 6L] true
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 [1L; 2L; 3L; 3L; 5L; 6L; (-15L); 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L)] true
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 32L; 14L; 9L; 14L] true
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 [0L; 12L; 1L; 2L; 3L; 4L; 5L; (-5L); (-10L); (-6L); (-20L); (-30L); 10L; 20L; 30L] true
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 [25L; (-40L); 8L; 7L; (-5L); 33L; (-6L); 32L; 14L; 14L; (-20L)] true
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 [2L; (-2L); (-4L); 5L; 6L; (-199L); (-7L); (-8L); (-6L); 9L; 10L; (-12L); (-3L)] true
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 [(-20L); 8L; (-20L); 7L; 33L; (-6L); 14L; 8L; 200L; 0L; 7L] false
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 [(-20L); 8L; (-20L); 7L; 33L; (-6L); 14L; (-9L); 200L; 7L] false
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 [1L; 2L; 3L; (-800L); 4L; 5L; 6L; 7L; (-15L); 9L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L)] true
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 [1L; 2L; (-3L); 5L; 6L; (-8L); 9L; 10L; (-11L); (-12L); 1L] true
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 [8L; (-20L); 7L; 33L; (-6L); 14L; (-9L); 200L; 7L] false
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 [1L; 2L; 3L; 3L; 5L; 6L; (-15L); 9L; 11L; (-11L); (-12L); (-13L); (-14L)] true
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 [1L; 2L; 3L; 4L; (-200L); (-600L); (-5L); (-6L); 3L; (-15L); 7L] true
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-91L); 200L; 1000L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L; 30L; (-91L)] true
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 [1L; 2L; (-3L); (-8L); 5L; 6L; (-7L); (-8L); 9L; (-12L); (-8L)] true
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 [(-5L); 8L; 7L; (-5L); 33L; (-7L); 14L; 9L; 14L; (-90L); 14L; 14L] false
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 [2L; (-2L); (-4L); 5L; 6L; (-7L); (-8L); (-6L); 9L; 10L; (-12L); (-3L); 6L] true
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 [(-21L); (-20L); 7L; 33L; (-7L); (-6L); 13L; 9L; 7L; 7L; (-3L)] true
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 [25L; 8L; (-5L); 33L; (-6L); 14L; 7L; (-5L); 25L] false
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 [1L; 2L; (-7L); (-3L); (-8L); (-4L); 5L; (-7L); (-8L); 9L; (-12L); (-8L)] true
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 [25L; (-20L); 7L; (-5L); 11L; 33L; (-6L); 14L; 9L; 14L; 7L; 8L; 11L] true
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 [25L; 8L; (-5L); 14L; 9L; 7L; (-5L)] false
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 [25L; (-20L); (-19L); 8L; 7L; (-5L); 33L; (-6L); 32L; 14L; 9L; 14L] true
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 [25L; (-20L); 12L; 8L; 8L; 33L; (-6L); 14L; 10L; 7L; 26L; 7L] true
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 [25L; 8L; (-5L); 5L; 14L; 9L; 7L; (-5L); (-5L)] false
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 [(-60L); 0L; 12L; 1L; 2L; 3L; 4L; 5L; (-5L); (-10L); (-6L); (-20L); (-30L); 10L; 20L; 30L] true
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 [20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L; (-900L)] true
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 [(-5L); 8L; 7L; (-5L); (-8L); 33L; (-7L); 14L; 9L; 14L; (-19L); 14L; (-7L)] true
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 [10L; 20L; (-40L); (-50L); (-60L); (-20L); (-70L); (-80L); 100L; 200L; 2L; 300L; (-400L); (-500L); (-600L); 3L; (-800L); (-900L); 1000L; (-50L); 75L; 10L] true
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 [11L; 12L; 13L; (-30L); 12L; (-9L); 10L; (-4L); (-3L)] true
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 [10L; 20L; (-40L); (-50L); (-60L); (-20L); (-70L); (-80L); 100L; 200L; 2L; 300L; (-400L); (-500L); (-600L); 3L; (-800L); (-900L); 1000L; (-50L); 75L; (-7L); 75L] true
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 [10L; 20L; 30L; (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; 5L; (-500L); 2L; (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L] true
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 [2L; (-2L); (-4L); (-400L); 6L; (-7L); (-8L); (-6L); 9L; 10L; (-12L); (-3L)] true
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 [1L; 2L; (-3L); 5L; 6L; (-8L); 9L; 10L; (-11L); (-12L); (-3L); 2L; (-8L)] true
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 [(-8L); 1L; 2L; 3L; 4L; 5L; (-10L); (-6L); (-20L); (-30L); 10L; 20L; 30L] true
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); 100L; 200L; 300L; (-500L); (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L; 200L; 20L] true
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 [1L; 2L; (-3L); (-4L); 5L; (-7L); (-8L); 9L; (-6L); 10L; (-11L); (-12L); (-12L)] true
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 [25L; (-20L); 13L; 8L; 8L; 33L; (-6L); 14L; 10L; 7L; 26L; 7L] true
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 [25L; 8L; (-4L); 33L; (-6L); 14L; 7L; (-5L); 33L] false
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 [1L; 2L; 3L; (-5L); (-6L); (-15L); (-10L); 7L] true
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 [1L; 2L; 3L; (-800L); 4L; 5L; 6L; 7L; (-15L); 9L; 9L; 11L; (-11L); (-12L); (-13L); (-40L); (-14L); (-15L); (-11L)] true
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 [1L; 2L; 3L; 4L; (-5L); (-6L); 3L; (-15L); 3L; 7L; (-5L)] true
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 [(-21L); (-20L); 7L; 33L; 7L; (-6L); 13L; 9L; 7L; 7L; (-3L)] true
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 [1L; 2L; (-8L); 5L; 6L; (-8L); 9L; 26L; 10L; (-11L); (-12L); (-3L); 2L; (-8L)] true
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 [2L; (-2L); (-4L); 6L; (-7L); (-8L); 9L; 10L; (-12L); (-3L)] true
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 [10L; 20L; 30L; (-40L); 75L; (-50L); (-60L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); 1000L; (-50L); 75L; (-8L); 1000L] true
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 [10L; 20L; 30L; (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; 5L; (-500L); 2L; (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L] true
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 [(-21L); (-20L); 7L; 33L; 7L; 8L; (-6L); 13L; 9L; 7L; 7L; (-3L); (-6L)] true
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 [(-20L); 8L; (-20L); 7L; 33L; (-6L); 14L; 8L; 7L; 7L; 8L] false
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 [(-2L); (-4L); 6L; (-7L); (-8L); 9L; 10L; (-12L); (-3L)] true
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 [(-20L); 8L; (-20L); 7L; 33L; (-6L); 14L; (-9L); 7L] false
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 [1L; 2L; 3L; 3L; 5L; 6L; (-15L); 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-12L)] true
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 [11L; 12L; 13L; (-30L); (-9L); 10L; (-4L); (-3L)] true
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 [(-20L); 8L; 7L; 33L; (-7L); (-6L); 13L; 9L; 7L; 7L] true
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 [10L; 20L; 30L; (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; 5L; (-500L); 2L; (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L; (-900L)] true
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 [25L; 8L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; 7L; (-6L)] false
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 [2L; (-2L); (-4L); (-80L); 6L; (-7L); (-8L); (-6L); 9L; 10L; (-12L); (-3L); 6L; 6L] true
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 [1L; 2L; (-3L); (-4L); 5L; 6L; (-7L); (-8L); 9L; 10L; (-12L); 9L; (-3L)] true
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 [25L; 33L; 7L; (-5L); 33L; (-6L); 14L; 14L; 7L; 8L; 25L] false
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 [(-20L); 8L; 7L; 33L; (-7L); (-6L); 13L; 9L; 7L; 9L; 13L] true
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 [1L; 2L; 3L; (-15L); 4L; 7L; (-15L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L); 9L] true
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 [6L; 7L; 25L; (-5L); (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; (-4L); 9L; 14L; 7L; (-10L)] true
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 [2L; (-3L); 5L; (-50L); 6L; (-8L); 9L; 10L; (-11L); (-12L); 9L] true
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 [(-600L); (-20L); 8L; (-20L); 7L; 33L; (-6L); 14L; 7L; 8L] false
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 [1L; 1L; 3L; (-800L); (-15L); 4L; 5L; 6L; 7L; (-15L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L); 1L] true
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 [2L; (-3L); 5L; (-50L); 6L; (-8L); 9L; 10L; (-11L); (-6L); 9L] true
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 [1L; 2L; 3L; (-800L); 4L; 5L; 6L; 7L; (-15L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-13L); (-15L); (-11L)] true
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-91L); 9L; 200L; 1000L; 300L; (-400L); (-500L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L; 30L; (-91L)] true
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 [25L; 8L; 33L; (-6L); 14L; 7L; (-5L)] false
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 [1L; 700L; 2L; (-3L); (-4L); 5L; (-8L); (-8L); 9L; 10L; (-11L); (-12L); 2L; (-8L)] true
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L; 700L; 300L] true
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 [(-21L); (-20L); 7L; 33L; 1000L; (-7L); (-6L); 13L; 9L; 7L; 7L; (-3L)] true
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-11L)] true
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 [1L; 2L; 3L; 4L; (-11L); 5L; 6L; 7L; (-15L); 14L; 8L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-15L); 7L; 7L] true
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 [(-30L); 10L; 20L; 30L; (-40L); (-50L); (-61L); (-70L); (-80L); (-90L); 100L; 100L; 300L; (-500L); (-600L); (-14L); (-800L); (-900L); (-7L); 0L; (-50L); 75L; 200L; 20L] true
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 [25L; 8L; 8L; (-5L); 33L; (-6L); 14L; 9L; 7L; (-5L); 8L] false
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 [2L; (-2L); (-4L); 5L; 6L; (-8L); (-12L); (-6L); 9L; 10L; (-12L); (-3L)] true
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 [1L; 2L; 3L; 4L; 6L; 7L; 3L; 2L; 14L; 8L; 9L; 10L; (-11L); (-12L); (-14L); (-15L); 7L] true
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 [1L; 2L; 3L; 4L; (-11L); 5L; 6L; 7L; (-15L); 8L; 9L; (-11L); (-12L); (-91L); (-14L); (-15L); 7L] true
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 [1L; 2L; (-3L); (-4L); 5L; 6L; (-7L); (-8L); 9L; 10L; (-11L); 7L; (-12L); 2L] true
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 [32L; 25L; 8L; 7L; (-5L); (-6L); 5L; 9L; 14L; 3L] false
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 [25L; (-20L); 7L; (-5L); 11L; 33L; (-6L); 14L; 9L; 14L; 7L; 11L; 11L; (-5L)] true
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 [1L; 1L; (-3L); 5L; (-50L); 6L; (-8L); 9L; 1000L; (-11L); (-12L)] true
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 [0L; 0L; 100L; 0L; 0L; 12L; 0L; 0L; 0L; 0L; (-1L); 0L; 100L] true
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 [25L; (-20L); 8L; 7L; 33L; (-6L); 14L; 9L; (-21L); 14L; 7L; (-10L); (-10L)] true
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 [1L; 5L; 2L; 3L; 4L; 5L; 6L; 7L; 9L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-11L)] true
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 [24L; (-20L); 8L; 8L; 7L; (-5L); 33L; (-4L); 9L; 14L; 7L] true
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 [2L; (-3L); (-3L); 5L; 6L; (-7L); (-8L); 9L; 10L; (-12L)] true
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 [32L; 25L; 8L; 7L; (-5L); (-6L); 5L; 9L; 14L; 3L; 32L] false
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 [(-20L); 8L; (-20L); 7L; 33L; 14L; (-6L); 14L; 8L; 7L; 7L; (-20L)] false
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 [12L; 13L; 14L; (-2L); (-10L); (-4L); 8L] true
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 [12L; 13L; 14L; (-2L); (-3L); (-4L); 12L] false
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 [2L; 2L; 3L; (-15L); 4L; 7L; (-15L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L); 7L] true
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 [2L; (-2L); (-4L); 6L; (-7L); (-8L); 9L; 10L; (-3L); 6L] true
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 [25L; (-20L); 7L; (-5L); 11L; 33L; (-6L); 32L; 14L; 7L; 8L; 11L; 14L; 32L; 11L] true
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); 700L; (-14L); (-800L); (-900L); (-7L); 0L; (-50L); 75L; 700L; 300L; (-50L)] true
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 [1L; 2L; (-8L); 5L; 6L; (-8L); 9L; 26L; 10L; (-11L); (-12L); 2L; (-8L)] true
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 [2L; (-2L); (-4L); (-80L); 6L; (-7L); (-8L); (-6L); 9L; (-12L); (-3L); 6L] true
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 [24L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; 7L; (-10L); (-10L)] false
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-13L); (-13L); (-14L); (-11L); (-13L)] true
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 [(-600L); (-20L); 8L; (-20L); 7L; 33L; (-6L); 14L; 9L; 7L; 7L; 9L] false
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 [2L; (-2L); (-4L); 5L; 6L; (-199L); (-7L); (-8L); (-6L); 9L; 10L; (-12L); (-3L); (-8L)] true
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; (-4L); 9L; 14L; (-800L); 25L] true
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 [0L; 0L; 100L; 0L; 0L; 12L; 12L; 0L; 0L; 0L; 0L; (-1L); 0L; 100L] true
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 [(-500L); 2L; (-2L); (-4L); 6L; (-7L); (-8L); 9L; 10L; (-3L); 6L] true
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 [1L; 2L; 3L; (-800L); 4L; 5L; 6L; 7L; 9L; 9L; 11L; (-11L); (-12L); (-13L); (-40L); (-14L); (-15L); (-11L)] true
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 [1L; 2L; 8L; 3L; 4L; 5L; (-2L); 6L; 8L; 9L; 10L; (-12L); (-13L); (-14L); (-15L); (-2L)] true
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 [1L; 2L; (-3L); 5L; 6L; (-8L); 9L; 10L; (-61L); (-12L)] true
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 [(-20L); 8L; 7L; 33L; (-7L); 13L; 9L; 7L; 9L] true
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 [(-21L); (-20L); 7L; 33L; (-7L); (-6L); 999L; 13L; 9L; 7L; 7L; (-3L); 7L] true
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 [1L; 5L; 2L; 3L; 4L; 5L; 6L; 7L; 9L; 9L; 10L; (-11L); (-12L); (-13L); (-11L)] true
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 [20L; 25L; (-20L); 8L; (-5L); 33L; (-6L); 14L; 9L; 7L; 7L; 14L] true
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 [(-2L); (-4L); 6L; (-7L); (-8L); 9L; 6L; (-12L); (-3L)] true
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 [2L; (-2L); (-4L); (-400L); (-7L); (-8L); 9L; 10L; (-3L); 6L; 6L] true
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 [1L; 2L; 3L; 5L; 6L; 7L; 8L; (-12L); (-12L); (-6L); (-12L); (-13L); (-14L); (-15L); 7L] true
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 [11L; 6L; 13L; 9L; 14L; (-3L); (-4L); 0L; (-8L)] true
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 [1L; 2L; (-3L); 5L; 6L; (-8L); 9L; (-12L); (-11L); (-12L)] true
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 [32L; 25L; 8L; 7L; (-5L); (-6L); 5L; 9L; 14L; 3L; 3L] true
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 [(-60L); 0L; 12L; 1L; 2L; 3L; 5L; (-10L); (-6L); (-20L); (-30L); 10L; 20L; 30L] true
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 [1L; 2L; (-3L); (-4L); 5L; 6L; (-8L); 9L; 10L; (-11L); (-12L)] true
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 [1L; 2L; (-3L); 5L; 6L; (-8L); 9L; 10L; (-11L); (-12L); (-8L)] true
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 [1L; 2L; (-8L); 5L; 6L; (-8L); 26L; 10L; (-11L); (-12L); 2L; (-8L)] true
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; (-12L); 10L; (-12L); (-4L); (-11L); (-12L); (-13L); (-14L); (-15L); 7L; (-12L)] true
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 [1L; 2L; 8L; 3L; 4L; 4L; (-2L); 6L; 8L; 9L; 10L; (-12L); (-13L); (-14L); (-15L); (-14L)] true
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 [1L; 2L; 3L; 4L; 7L; 3L; 14L; 8L; 9L; 10L; 2L; (-12L); (-14L); (-15L); 7L; (-12L)] true
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-20L); (-70L); (-80L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 3L; (-800L); (-900L); (-501L); 1000L; (-50L); 75L] true
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 [25L; 33L; 7L; 33L; (-7L); 14L; 9L; 14L; 7L; 8L; (-6L)] false
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 [25L; (-20L); 14L; 8L; 8L; 33L; (-6L); 14L; 10L; 7L; 26L; 7L] true
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 [1L; 2L; 3L; 1L; 4L; 5L; 6L; 7L; 8L; 10L; (-12L); (-11L); (-12L); (-13L); (-14L); (-15L); 7L; (-13L)] true
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 [1L; 2L; (-4L); 3L; 4L; (-5L); (-6L); (-15L); 7L] true
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 [10L; 20L; 30L; (-50L); (-60L); (-70L); (-61L); (-90L); 100L; 200L; 300L; (-400L); (-500L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L; 700L] true
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; (-12L); 10L; (-500L); (-12L); (-4L); (-11L); (-12L); (-13L); (-14L); (-15L); 7L] true
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 32L; 14L; 9L; 14L; 25L; 33L] true
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 [1L; 25L; (-3L); (-4L); 5L; 6L; 1000L; (-91L); (-8L); 9L; 10L; 7L; (-12L); 2L] true
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 [25L; 9L; 8L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; 7L] false
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 [1L; 2L; (-3L); 5L; (-50L); 6L; (-8L); 9L; 10L; (-12L)] true
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 [(-401L); (-5L); 100L; (-200L); (-400L); (-1L); 2L; (-3L); 4L; 100L] true
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L] true
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 [25L; (-20L); 8L; 7L; 33L; (-6L); 14L; 7L; 7L] false
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 [2L; (-7L); (-3L); (-8L); (-4L); 5L; (-8L); 9L; (-12L); (-8L)] true
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 [(-401L); 100L; (-400L); (-200L); 300L; (-400L); 11L; (-199L); 4L] true
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 [25L; 7L; (-14L); (-5L); 33L; 8L; 14L; 14L; 7L; (-5L)] true
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 [25L; (-20L); 8L; (-5L); 33L; (-6L); 15L; 9L; 7L; 7L; 14L] true
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 [6L; 7L; 25L; (-5L); (-20L); 8L; (-5L); 33L; (-6L); 14L; (-4L); 9L; 14L; 7L; (-10L)] true
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L; 200L; 20L; 700L] true
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 [2L; (-2L); (-4L); 5L; (-7L); (-8L); (-6L); 9L; 10L; (-12L); (-3L)] true
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 [(-401L); (-5L); 100L; (-200L); (-1L); 2L; (-3L); 4L; (-401L)] true
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 [1L; 2L; 3L; (-800L); 4L; 5L; 6L; 7L; (-15L); 9L; 9L; 11L; (-11L); (-12L); (-13L); (-40L); (-41L); (-14L); (-15L); (-11L)] true
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 [25L; (-20L); 8L; 8L; 33L; (-6L); 14L; 9L; 7L; 26L; 7L; 26L] true
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 [(-800L); 1L; 2L; 3L; (-800L); 5L; 6L; 7L; (-15L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L)] true
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-11L); (-11L)] true
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 [25L; 33L; (-20L); 7L; (-10L); (-5L); 11L; 33L; (-6L); 14L; 9L; 14L; 7L; 33L; 8L] true
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 [(-800L); 1L; 2L; 3L; 1L; 4L; 5L; 6L; 7L; 8L; (-12L); 10L; (-13L); (-11L); (-12L); (-13L); (-14L); (-15L); 7L] true
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 [2L; (-2L); (-80L); 6L; (-7L); (-8L); (-6L); 9L; (-12L); (-3L); 6L] true
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 [1L; 2L; (-3L); 5L; 4L; 6L; (-8L); 9L; 10L; (-61L); (-12L)] true
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-15L); 75L] true
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 [(-800L); 1L; 2L; 3L; (-800L); (-15L); 4L; 5L; 6L; 7L; (-15L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L); 1L] true
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-900L); (-7L); 0L; (-50L); 75L; 700L] true
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; (-4L); (-7L); 9L; 14L; 7L; 25L; 7L; (-4L)] true
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 [25L; (-20L); (-401L); 7L; (-5L); 11L; 33L; 300L; (-6L); 14L; 9L; 14L; 7L; 8L] true
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 [1L; 2L; 3L; (-5L); (-6L); (-15L); 7L] true
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 [1L; 33L; 3L; 4L; (-5L); (-6L); (-10L); 7L] true
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 [1L; 2L; (-13L); (-11L); (-800L); (-70L); (-15L); 4L; 5L; 6L; 7L; (-15L); (-14L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L)] true
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 [(-800L); 1L; 2L; 3L; (-800L); (-15L); 4L; 5L; 6L; 7L; (-15L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L); 1L; (-11L)] true
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 [2L; (-2L); (-4L); 5L; 6L; (-7L); (-8L); (-6L); 9L; 10L; (-12L); (-600L); (-3L)] true
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 [26L; 32L; 7L; (-5L); 33L; 33L; 13L; (-6L); 14L; 9L; 14L; 7L; 8L] false
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 [(-20L); (-20L); (-200L); 33L; 4L; (-20L); 14L; 8L; 7L; 7L; (-20L); 33L] false
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 [10L; 20L; 30L; (-40L); (-50L); (-8L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L; 200L; 20L; 700L; (-90L)] true
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 [20L; 25L; (-20L); (-14L); 8L; (-5L); 33L; (-6L); 14L; 9L; 7L; 7L; 14L; 7L] true
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 [1L; 3L; (-5L); (-6L); (-15L); (-10L); 7L] true
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 [25L; 8L; 8L; (-5L); (-50L); 33L; (-6L); 14L; 9L; 200L; 7L; (-5L); 7L] false
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 [1L; 2L; 3L; (-6L); (-6L); (-15L); (-10L); 7L; (-15L)] true
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 [2L; 8L; 10L; 3L; 4L; 5L; 6L; 9L; 10L; (-12L); (-13L); (-14L); (-15L); 8L] true
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 [1L; 2L; 3L; (-6L); (-6L); (-15L); (-7L); (-10L); 7L; (-15L)] true
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 [(-20L); 8L; (-20L); (-200L); 33L; 33L; (-6L); 14L; 8L; 7L; 7L; (-20L)] false
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 [25L; (-20L); 7L; (-5L); 33L; 33L; (-6L); 14L; 9L; 14L; 8L; 7L; 8L; 14L; 9L] true
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 [2L; 3L; 4L; (-5L); (-6L); (-60L); 3L; (-15L); 7L; 3L] true
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 [25L; (-14L); (-5L); 33L; (-6L); 14L; 14L; (-41L); 7L; (-5L)] false
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 [1L; 34L; 3L; 4L; (-5L); (-6L); (-10L); (-21L); 7L] true
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 [1L; 2L; 5L; 6L; (-8L); 9L; (-12L); (-11L); (-12L)] true
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 [1L; 2L; (-3L); (-4L); 5L; 6L; (-20L); (-8L); 9L; 10L; (-12L)] true
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 32L; 14L; 9L; 14L; 25L; 33L; 25L; 7L] true
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 [1L; 2L; 3L; 4L; 5L; 6L; 7L; (-15L); (-80L); 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L)] true
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-91L); 200L; 1000L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-7L); 0L; (-50L); 75L; 30L; (-91L); (-7L)] true
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 [(-20L); 8L; 7L; 33L; (-7L); (-6L); 13L; 7L; 9L] true
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 [8L; (-5L); 5L; 14L; 9L; 7L; (-5L); (-5L)] false
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 [25L; (-20L); 8L; (-5L); 8L; (-6L); 8L; 14L; 14L; 7L; (-10L)] true
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 [1L; 2L; (-13L); (-11L); (-800L); (-70L); (-15L); 4L; 5L; 6L; 7L; (-15L); (-14L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L); 4L; (-15L)] true
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 [2L; (-3L); (-51L); 5L; (-50L); 6L; (-8L); 9L; 32L; 10L; (-12L)] true
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 [1L; 2L; 3L; 4L; (-11L); 5L; 6L; 7L; (-15L); 14L; 8L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-15L); 7L; 9L] true
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 [2L; (-2L); (-4L); 5L; 6L; (-7L); (-8L); 9L; 10L; (-12L); (-3L); 6L] true
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 [10L; 20L; 30L; 32L; (-40L); (-50L); (-60L); (-20L); (-70L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 3L; (-800L); (-900L); 1000L; (-50L); 75L] true
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 [2L; 8L; 10L; 3L; 4L; 5L; 6L; 9L; 10L; (-12L); (-13L); (-14L); (-15L); 8L; 8L] true
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 [2L; (-3L); 5L; (-50L); 6L; (-8L); 9L; 10L; (-11L); (-6L); 9L; 9L] true
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 [1L; 3L; 4L; (-6L); (-14L); 7L; 2L; 2L] true
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 [2L; (-4L); 6L; (-7L); (-8L); 9L; 10L; (-12L); (-3L); (-8L)] true
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); 100L; 200L; 1000L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L; 30L; (-91L)] true
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 [1L; 2L; 8L; 3L; 4L; 5L; (-2L); 6L; 8L; 9L; 10L; (-12L); (-13L); (-14L); (-15L); (-2L); 4L] true
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 [0L; 0L; 0L; 0L; 0L; 0L; 0L; (-9L); 0L; 0L] true
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 [2L; (-2L); (-4L); (-80L); 6L; (-7L); (-8L); (-6L); 9L; 10L; (-12L); (-600L); (-3L); 6L] true
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 [10L; 20L; 30L; 32L; 75L; (-40L); (-50L); (-60L); (-20L); (-70L); (-80L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 3L; (-800L); (-900L); 1000L; (-50L); 75L] true
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 [(-800L); 1L; 2L; 3L; (-800L); (-15L); 4L; 5L; 6L; 7L; (-15L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L); 1L; 2L] true
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 [2L; (-2L); (-4L); 5L; (-7L); (-8L); 9L; 10L; (-12L); (-3L); 6L] true
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); (-7L); 0L; (-50L); 75L; (-900L); (-70L)] true
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 [1L; 2L; (-3L); 5L; 6L; (-8L); 9L; 10L; (-11L)] true
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 [7L; 25L; (-5L); (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; 7L; (-20L)] true
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 [(-60L); 0L; 12L; 1L; 2L; 3L; 5L; (-10L); 10L; (-6L); (-20L); (-30L); 10L; 20L; 30L] true
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 [10L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 999L; 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-70L); (-800L); (-900L); (-3L); 1000L; (-50L); 75L; 700L] true
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 [2L; (-4L); 6L; (-7L); (-8L); 9L; 10L; (-12L); (-500L); (-8L)] true
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 [1L; (-3L); (-4L); 5L; (-7L); (-8L); 9L; 10L; (-12L); (-12L)] true
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 [(-199L); 2L; 3L; 1L; 4L; 5L; 6L; 7L; 8L; 10L; (-12L); (-11L); (-12L); (-13L); (-14L); (-15L); 8L; 7L; (-13L); 7L] true
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 [(-5L); 8L; 7L; (-5L); 33L; 33L; (-7L); 14L; 9L; 14L; (-90L); 15L] false
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 [(-20L); 8L; 7L; 33L; (-7L); (-6L); 13L; 7L; 7L; 33L] true
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 [11L; 6L; 12L; 13L; 14L; (-2L); (-3L); (-4L); 0L; (-8L); 14L] true
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 [4L; 0L; 2L; 3L; 4L; (-800L); (-20L); (-30L); 20L; 30L; 5L] true
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 [25L; 32L; (-20L); 7L; (-5L); 33L; 33L; (-6L); 14L; 9L; 14L; 7L; 8L; 33L] true
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 [11L; 6L; 12L; 13L; 14L; (-3L); (-4L); 0L; (-8L); (-8L)] true
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 [2L; (-3L); (-8L); (-4L); 5L; (-8L); 9L; 3L; (-12L); (-8L)] true
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 [100L; (-200L); 300L; (-400L); (-1L); 2L; (-3L); 4L; 5L; 100L; (-200L)] true
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 [25L; (-20L); 7L; (-5L); 11L; 33L; (-6L); 14L; 9L; 14L; 7L; 11L; 11L; (-5L); 11L] true
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 [10L; 20L; 30L; (-40L); 75L; (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1001L; (-50L); 75L; (-8L); 1000L] true
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 [(-199L); 2L; 3L; 1L; 4L; 5L; 6L; 7L; 8L; 10L; (-14L); (-11L); (-12L); (-13L); (-14L); (-15L); 8L; 7L; (-13L); 7L] true
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 [2L; (-2L); (-4L); (-80L); 6L; (-7L); (-8L); (-401L); 9L; 10L; (-12L); (-3L); 6L; 6L] true
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 [1L; 2L; (-3L); (-4L); 4L; 6L; (-8L); 9L; 10L; (-11L); (-12L)] true
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 [(-20L); 8L; (-20L); 7L; 33L; 14L; 15L; (-6L); 14L; 8L; 7L; 7L; (-21L); (-20L); (-20L)] true
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 [25L; 8L; (-5L); 5L; 14L; 7L; (-5L)] false
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 [1L; 2L; (-3L); (-4L); 5L; (-7L); (-8L); 9L; (-6L); 10L; (-11L); (-12L); (-6L)] true
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 [8L; (-20L); 7L; 33L; (-6L); 14L; (-9L); 7L; (-6L)] false
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 [1L; 2L; (-3L); (-4L); 5L; (-6L); 75L; (-7L); (-8L); 9L; 9L; (-13L); (-11L); (-12L); 2L] true
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 [1L; 5L; 2L; 3L; 4L; 5L; 6L; (-2L); 9L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-11L)] true
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 [(-20L); 8L; (-20L); (-200L); 33L; (-6L); 4L; 14L; 8L; 7L; 32L; 7L; (-20L); 33L; (-6L)] false
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 [2L; (-2L); (-4L); 6L; (-7L); (-8L); 9L; 10L; (-12L); (-3L); (-8L)] true
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 [25L; (-40L); 8L; 7L; (-5L); 33L; (-6L); 32L; 14L; 14L; (-20L); 8L] true
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 [(-21L); (-20L); 7L; 33L; 7L; 8L; (-6L); 13L; 9L; 7L; 7L; (-3L); (-6L); 33L] true
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 [1L; 2L; 3L; (-2L); (-5L); (-6L); (-15L); 7L; (-15L)] true
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 [(-20L); 8L; (-20L); 7L; 33L; (-6L); 14L; (-9L); 7L; 33L] false
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 [2L; 8L; 10L; 3L; 4L; 5L; 6L; (-70L); 9L; 10L; (-13L); (-14L); (-15L); 8L] true
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 [1L; 2L; 3L; 4L; 5L; 6L; 7L; (-15L); (-80L); 9L; 11L; (-11L); (-12L); (-13L); (-15L); (-11L)] true
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 [25L; (-20L); (-5L); 11L; 33L; (-6L); 14L; 9L; 14L; 7L; 8L; 11L] true
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 [2L; (-2L); (-80L); 6L; (-7L); (-8L); 9L; 10L; (-12L); (-3L); 6L; (-12L)] true
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 [100L; (-400L); (-1L); 2L; (-400L); 4L; (-9L); 100L; (-200L)] true
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 [25L; (-20L); 7L; (-61L); 11L; 33L; (-6L); 14L; 9L; 14L; 7L; 8L; 11L] true
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 [(-20L); 8L; 7L; 33L; (-7L); (-6L); 13L; 9L; 7L; 7L; 33L; 7L; (-6L)] true
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 [0L; 0L; 100L; 10L; 0L; 12L; 0L; 0L; 0L; 0L; 0L; 100L] true
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 [1L; 2L; 3L; (-5L); (-6L); (-15L); (-10L); 7L; 7L] true
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 [12L; 13L; 14L; (-2L); (-3L); (-4L); (-8L); 12L; 12L] true
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 [2L; (-3L); (-4L); 5L; (-13L); (-7L); (-8L); 9L; 10L; (-12L)] true
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 [1L; 3L; 4L; 5L; 6L; 7L; (-15L); 14L; 9L; 10L; (-11L); (-12L); (-13L); 14L; (-15L); 7L; 2L; 14L; 1L] true
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 [1L; 1L; 3L; (-800L); (-15L); 4L; 5L; 6L; 7L; (-15L); 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L); 9L; 1L] true
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 [25L; 9L; 8L; 7L; (-5L); 33L; (-6L); 14L; (-21L); 14L; 7L; 14L] true
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 [2L; (-2L); (-4L); 5L; 6L; (-199L); (-7L); (-8L); (-6L); 9L; 10L; (-3L); (-6L)] true
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 [1L; 2L; (-13L); (-200L); 3L; (-800L); (-15L); 4L; 5L; 6L; 7L; (-15L); (-14L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L); (-14L)] true
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 [(-21L); (-20L); 7L; 33L; (-4L); (-6L); 13L; 9L; 7L; 7L; (-3L)] true
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 [1L; 2L; 9L; 3L; 3L; 5L; 6L; (-15L); 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-12L)] true
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 [(-20L); (-20L); (-200L); 33L; 4L; (-20L); 14L; 32L; 7L; 7L; (-20L); 33L] false
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 [1L; 2L; (-7L); (-3L); (-8L); (-4L); (-6L); 5L; (-7L); (-8L); 9L; (-12L); (-8L)] true
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 [1L; (-3L); (-4L); 5L; 9L; (-7L); (-8L); 9L; 10L; (-11L); 7L; (-12L); 2L] true
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 [25L; 8L; (-5L); (-10L); (-6L); 14L; 7L; (-5L); 25L] false
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 [12L; 13L; 14L; 12L; (-2L); (-3L); (-4L); (-8L)] true
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 [25L; 12L; (-20L); 8L; (-5L); 33L; (-6L); 14L; 9L; 7L; 7L] true
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 [1L; (-90L); 2L; (-3L); 5L; 6L; (-8L); 9L; 10L; (-11L); (-12L)] true
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 [25L; 33L; (-6L); 14L; 7L; (-5L)] false
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 [25L; (-20L); 7L; (-5L); 11L; 33L; (-7L); 14L; 9L; 14L; 7L; 11L; 11L; (-5L); 11L] true
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 [(-20L); 8L; (-20L); 7L; 33L; (-5L); 14L; (-9L); 7L; 33L] true
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-600L); 700L; (-800L); (-51L); (-900L); 1000L; (-50L); 75L; (-70L); (-80L)] true
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 [25L; (-20L); 8L; (-5L); 33L; (-6L); 9L; 7L; 7L; 14L] true
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 [2L; (-4L); 6L; (-7L); (-8L); 9L; 10L; (-12L); (-3L); (-8L); (-8L)] true
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 [0L; (-1L); 0L; 100L; 0L; 0L; 12L; 0L; 0L; 0L; 0L; (-1L); 0L; 100L; 0L] true
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 [13L; 14L; (-2L); (-4L); 12L] false
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 [1L; 2L; 3L; (-800L); 4L; 5L; 6L; 7L; 9L; 9L; 12L; (-11L); (-12L); (-13L); (-40L); (-14L); (-15L); (-11L)] true
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 [1L; 2L; (-12L); 3L; 4L; 5L; 6L; 7L; 8L; (-12L); 10L; (-12L); (-11L); (-12L); (-13L); (-14L); (-15L); 7L] true
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 [1L; 2L; 3L; 4L; (-5L); 4L; (-6L); 3L; (-15L); 3L; 7L; (-5L)] true
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 [25L; 7L; (-5L); 11L; 33L; (-6L); 14L; 9L; 7L; 11L; 33L; 11L; (-200L); 11L] true
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 [1L; 2L; 3L; 4L; (-11L); 5L; 6L; 7L; (-15L); 14L; 8L; 9L; 5L; 10L; 3L; (-11L); (-12L); (-13L); (-14L); (-15L); (-20L); 2L] true
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 [13L; 7L; 25L; (-5L); 75L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; (-4L); 9L; 14L; 7L; (-10L)] true
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 [(-600L); (-20L); 8L; (-20L); 7L; 33L; (-7L); 14L; 9L; 7L; 9L; 9L] false
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 [25L; (-20L); 7L; (-5L); 11L; 33L; (-6L); (-21L); 14L; 9L; 14L; 7L; 11L; 11L; (-5L); 11L] true
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 [1L; 2L; (-13L); (-200L); 3L; (-800L); (-15L); 4L; 5L; 6L; 7L; (-15L); (-14L); 8L; 9L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L); (-14L)] true
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 [(-21L); (-20L); 7L; 33L; 7L; (-6L); 13L; 7L; (-3L)] true
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 [0L; 12L; 1L; 2L; 3L; 3L; 4L; 5L; (-5L); (-10L); (-6L); (-20L); (-30L); 10L; 20L; 30L] true
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 [25L; (-20L); 999L; 8L; 7L; (-5L); 33L; (-6L); 14L; 9L; 7L; 7L; 14L] true
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 [10L; 20L; 30L; 32L; 75L; (-40L); (-50L); (-20L); (-70L); 100L; 200L; 300L; (-400L); (-500L); (-600L); (-80L); 3L; (-800L); (-900L); 1000L; (-50L); 75L; (-80L)] true
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 32L; 14L; 9L; 14L; 25L; 33L; 25L; 7L; 14L] true
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 [1L; 2L; 3L; 4L; (-5L); 7L] true
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 [1L; 2L; 3L; 4L; (-11L); 6L; 7L; (-15L); 2L; 14L; 8L; 9L; 10L; (-11L); (-12L); (-14L); (-15L); 7L; 3L] true
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 [2L; 8L; 10L; 3L; 4L; 5L; 6L; 9L; 10L; 9L; (-14L); (-12L); (-13L); (-14L); (-15L); 8L] true
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 [25L; 9L; 8L; 7L; (-5L); 33L; (-60L); 14L; (-21L); 14L; 7L; 14L] true
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 [25L; (-14L); (-5L); 33L; (-6L); 14L; 14L; (-41L); 7L; (-5L); 33L] false
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 [1L; 2L; 3L; (-800L); (-15L); 4L; 5L; (-16L); 7L; (-15L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-16L); (-11L)] true
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 [(-20L); 8L; (-20L); (-200L); 33L; 33L; (-6L); 6L; 14L; 8L; 7L; 7L; 10L] true
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 [2L; (-2L); (-4L); (-80L); 6L; (-7L); (-8L); 9L; 10L; (-12L); (-3L); 6L; 6L] true
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 [1L; 2L; (-3L); 13L; 6L; (-8L); 9L; (-12L); (-11L); (-12L)] true
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 [11L; 6L; 13L; 14L; (-2L); (-3L); (-4L); 0L; (-8L); 6L] true
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 [8L; 10L; 3L; 4L; 5L; 6L; 9L; 10L; (-12L); (-13L); (-14L); (-15L); 8L; 8L] true
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 [1L; (-90L); 2L; (-3L); 5L; (-8L); 9L; 10L; (-11L); (-12L); (-8L)] true
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 [(-20L); 8L; (-20L); 7L; 33L; (-6L); 14L; 8L; 7L; 7L; 8L; (-6L)] false
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 [10L; 20L; 30L; (-40L); 75L; (-50L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L; (-8L); 1000L] true
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 [(-20L); 8L; (-20L); (-21L); 7L; 33L; (-6L); 14L; 8L; 7L; 7L] true
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 [99L; 0L; 0L; 100L; 0L; 0L; 12L; 12L; 0L; 0L; 0L; (-1L); 0L; 100L] true
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 [1L; 2L; (-3L); (-4L); 5L; 6L; (-20L); (-8L); 9L; (-12L)] true
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 [1L; 2L; 2L; (-10L); 5L; 6L; (-8L); 9L; 10L; (-11L); (-12L); 1L] true
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); 100L; 200L; 1000L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-501L); (-7L); 0L; (-50L); 75L; 30L; (-91L); 300L] true
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 [1L; 33L; 3L; 4L; (-5L); (-500L); (-10L); 7L] true
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 [1L; 2L; (-3L); (-20L); 5L; 6L; (-8L); 9L; 10L; (-11L); (-12L)] true
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 [25L; 8L; (-5L); (-10L); (-6L); 14L; 7L; 25L] false
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 [25L; (-20L); 8L; 7L; (-20L); (-5L); 33L; (-6L); 14L; 9L; 7L; 7L; 14L] true
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 [(-900L); 1L; 2L; 3L; 4L; (-11L); 6L; 7L; (-15L); 2L; 14L; 8L; 9L; 10L; (-11L); (-12L); (-14L); (-15L); 7L] true
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 [11L; 12L; 13L; (-9L); 10L; (-4L); (-3L)] true
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 [6L; 7L; 25L; (-5L); (-20L); 8L; (-5L); 33L; (-6L); 14L; (-4L); 9L; 15L; 7L; (-10L)] true
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 [2L; (-3L); (-3L); 5L; (-11L); 6L; (-7L); (-800L); (-8L); 9L; 10L; (-12L)] true
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 [(-800L); 1L; 2L; 3L; (-800L); (-15L); 4L; 5L; 6L; 7L; (-15L); 8L; 9L; 11L; (-11L); (-12L); (-13L); (-14L); (-15L); (-11L); 9L] true
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 [2L; (-2L); (-4L); (-80L); 6L; (-7L); (-8L); (-6L); 9L; 10L; (-12L); (-600L); (-90L); (-3L); 6L] true
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 [1L; 2L; 8L; 3L; 4L; 5L; (-2L); 6L; 8L; 9L; 10L; (-12L); (-14L); (-15L); (-2L); 4L] true
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 [1L; 2L; 3L; 3L; 5L; 6L; 7L; (-15L); 8L; 9L; 11L; (-11L); (-12L); (-80L); (-14L); (-15L)] true
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 [1L; (-500L); 2L; (-3L); 5L; 4L; 6L; (-8L); 9L; 10L; (-61L); (-12L)] true
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 [25L; 33L; 7L; 33L; (-7L); 14L; 9L; 14L; 7L; 8L; (-6L); (-6L); (-5L); (-6L); (-6L)] false
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 [1L; 2L; 3L; (-800L); 4L; (-9L); 5L; 6L; 7L; (-15L); 9L; 9L; 11L; (-11L); (-12L); (-13L); (-40L); (-41L); (-14L); (-15L); (-11L); (-11L)] true
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 [(-600L); 1L; 2L; 3L; 4L; 7L; (-5L); (-6L); 7L; (-5L)] true
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-11L); (-11L); 9L] true
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 [1L; 700L; 2L; (-3L); (-4L); 5L; (-8L); (-8L); 9L; 10L; (-11L); (-2L); 2L; (-8L); (-11L)] true
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 [1L; 2L; 3L; 1L; (-2L); (-5L); (-15L); 7L; (-15L)] true
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 [32L; 7L; 8L; 7L; (-5L); (-6L); (-91L); 5L; 9L; 14L; 3L] false
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 [(-800L); 1L; (-30L); 2L; 3L; (-800L); (-15L); 4L; 5L; 6L; 7L; (-15L); 8L; 24L; 9L; 11L; (-11L); (-12L); (-14L); (-15L); (-11L); 1L] true
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 [(-401L); (-5L); (-199L); 100L; (-200L); (-400L); (-1L); 2L; (-3L); (-14L); 100L] true
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 [0L; 0L; 0L; 0L; 0L; 0L; 0L; 0L; 0L; 0L] true
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 [25L; (-20L); 7L; (-5L); 11L; 33L; (-7L); 14L; 9L; 14L; 7L; 11L; 11L; (-5L); 11L; (-5L)] true
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 [25L; 8L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; 7L; (-6L); (-6L)] false
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 [24L; (-20L); 8L; 8L; 7L; (-5L); (-91L); 33L; (-4L); 9L; 14L; 7L; 7L] true
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 [1L; 2L; 3L; 5L; 4L; 7L; 3L; 14L; 8L; 9L; 10L; 2L; (-12L); (-14L); (-15L); 7L; (-12L)] true
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 [(-20L); 8L; 7L; 33L; (-6L); 14L; 8L; 7L; 7L; 8L; (-6L)] false
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 [1L; 2L; 1000L; 4L; 5L; 6L; 7L; (-15L); (-80L); 9L; 11L; (-11L); (-12L); (-13L); (-15L); (-11L); 2L] true
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-20L); (-70L); (-80L); 100L; 20L; 200L; 300L; (-400L); (-500L); (-599L); 3L; (-800L); (-900L); (-501L); 1000L; (-50L); 75L] true
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 [(-6L); 25L; 7L; (-5L); 33L; (-6L); 14L; 7L; 25L] false
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 [] false
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 [1L; (-1L)] false
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 [2L; 2L; 2L] false
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 [(-1L); 0L; 1L; 2L; (-2L); (-1L)] true
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 [1L; 2L] false
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 [1L; 2L; 3L] false
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 [(-1L); 0L; 1L] true
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 [1L; 2L; 3L; 4L; 5L] false
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 [(-1L); (-2L); (-3L); (-4L); (-5L)] false
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 [0L; 0L; 0L; (-20L); 0L; 0L; (-7L); 0L; 0L] true
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 [0L; 1L; 2L; 3L; 4L; 5L; (-10L); (-20L); (-30L); 10L; 20L; 30L; (-10L)] true
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L] true
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 [25L; (-20L); 8L; (-5L); 33L; (-6L); 14L; 9L; 14L] true
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 2L; (-15L); 1L] true
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 [25L; (-20L); 8L; 0L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L] true
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 [100L; 200L; 300L; (-400L); (-500L); 300L; 14L; 700L; (-800L); (-900L); 1000L; 75L] true
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 [0L; 0L; (-20L); 0L; 0L; (-14L); 0L; 0L] true
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-13L); 2L; (-15L); 1L; (-12L); 2L] true
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L; 100L] true
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 [100L; (-200L); 300L; (-400L); (-1L); 2L; 0L; (-3L); 4L; (-1L)] true
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 [25L; (-20L); 8L; 0L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; 14L] true
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 [1L; 2L; (-3L); (-4L); 6L; (-7L); (-8L); 9L; 10L; (-11L); (-12L)] true
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 [25L; (-20L); 8L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-50L); (-20L)] true
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 [100L; 300L; (-400L); (-1L); 2L; (-3L); 4L] true
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 [11L; 12L; 13L; 14L; (-2L); (-3L); 14L; (-4L); 11L; 11L] false
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 [25L; (-20L); 8L; 7L; (-5L); 33L; 14L; 9L] true
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 [25L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L] false
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 [100L; 200L; 300L; (-400L); (-500L); 300L; 14L; 700L; (-800L); (-900L); 1000L; 75L; (-500L); 300L] true
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 [7L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L] false
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 [100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); 1000L; (-50L); 75L; 75L] true
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 [(-12L); (-200L); 300L; (-400L); (-1L); 2L; 0L; (-3L); 4L; (-1L)] true
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-40L); 10L; (-11L); (-12L); (-90L); 1L; (-13L); 2L; (-15L); 1L] true
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 [0L; 0L; 0L; (-20L); 0L; 0L; (-40L); (-7L); 0L; 0L] true
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 [10L; 12L; 13L; 14L; (-2L); (-3L); (-4L); 11L] false
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 [0L; 0L; (-20L); 0L; 0L; (-14L); 0L; (-11L)] true
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 [25L; (-20L); 8L; 0L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; 14L; 25L] true
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 2L; (-14L); 1L; 2L] true
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 [10L; 200L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 7L; 100L] true
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 [100L; (-200L); 300L; (-1L); 2L; (-3L); 300L; 4L] true
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 [25L; (-20L); 8L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-50L); (-20L); 9L] true
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 [1L; 2L; (-3L); (-4L); 5L; 6L; (-7L); (-8L); 9L; 10L; (-11L); (-12L); (-8L)] true
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 [10L; 200L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 100L] true
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 [1L; 2L; 3L; 4L; 5L; 6L; 7L; (-13L); 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 2L; (-14L); 1L; 2L] true
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 [0L; 0L; 0L; 0L; 0L; (-12L); 0L; 0L; 0L; 0L] true
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 [0L; 0L; 0L; 0L; 0L; (-7L); 0L; 0L; 0L] true
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-13L); 2L; (-15L); 1L; (-12L); 2L; (-12L)] true
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 [0L; 1L; 25L; 3L; 4L; 5L; (-10L); (-20L); (-30L); 10L; 20L; 30L] true
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 [1L; 2L; 2L; (-4L); 6L; (-7L); (-8L); 9L; 10L; (-11L); (-12L)] true
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 [1L; 2L; 3L; 4L; 5L; 6L; 7L; (-13L); 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 2L; (-14L); 1L; 2L; 6L] true
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-40L); 10L; (-10L); (-12L); (-13L); (-2L); 2L; (-15L); 1L] true
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 [100L; (-200L); 300L; (-1L); 2L; (-3L); 300L; (-10L)] false
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; 4L; 9L; 14L] true
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 [100L; 300L; (-400L); (-500L); 300L; 14L; 700L; (-800L); (-900L); 1000L; 75L; 1000L] true
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 [25L; (-20L); 8L; 0L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; 8L] true
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 [10L; 12L; 13L; 14L; (-2L); (-3L); (-4L); 11L; 75L] false
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 [25L; (-20L); 8L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-50L); (-20L); 9L; 9L] true
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 [10L; 100L; 199L; 300L; (-400L); (-500L); 300L; 14L; 700L; (-800L); 1000L; 75L] true
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 [25L; (-20L); 8L; 0L; 1L; 7L; 33L; (-6L); 14L] false
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 [1L; 2L; (-3L); (-4L); 5L; 6L; (-7L); (-8L); 9L; 100L; (-11L); (-12L); (-8L)] true
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 9L; (-5L)] true
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 [0L; 0L; 0L; (-20L); 0L; (-40L); (-7L); 0L; 0L; 0L] true
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 [100L; (-200L); 300L; (-1L); (-3L); 300L; (-10L)] false
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 [100L; (-40L); (-400L); (-1L); 2L; (-3L); 4L; 4L] true
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 [25L; (-20L); 8L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-50L); (-20L); (-20L)] true
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 [100L; (-40L); (-400L); (-1L); 2L; (-3L); (-13L); 4L] true
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 [100L; 200L; 300L; (-400L); (-500L); 300L; 14L; 700L; (-800L); (-900L); 1000L; 75L; (-500L)] true
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 [0L; 0L; 0L; 0L; 0L; (-1L); (-12L); 0L; 0L; 0L; 0L] true
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 [1L; 2L; 3L; 4L; 0L; (-5L); (-6L); (-10L); 7L] true
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 [1L; 2L; 3L; 4L; 5L; 6L; 7L; (-13L); 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 2L; 1L; 2L] true
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 [100L; 300L; (-400L); (-1L); 4L] true
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 [(-20L); 8L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-50L); (-20L); (-20L)] false
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 [10L; 200L; 20L; 30L; (-40L); (-41L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 100L] true
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 [200L; 300L; (-399L); (-500L); 300L; 14L; 700L; (-800L); (-900L); 1000L; 75L; (-500L)] true
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-13L); (-12L); (-13L); 2L; (-15L); 1L; (-12L); 2L; 3L] true
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 [0L; (-1L); 0L; (-20L); 0L; 0L; (-14L); 0L; 0L] true
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 [1L; 2L; 3L; 4L; 0L; (-5L); (-6L); (-10L); (-40L); 7L; 3L] true
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 [25L; (-20L); 8L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-50L); (-20L); (-20L); (-20L)] true
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 [(-12L); (-200L); 300L; (-400L); (-1L); 2L; 0L; (-3L); 4L; (-1L); 300L] true
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 [25L; (-20L); 8L; 7L; 33L; (-6L); 9L] false
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 [100L; 200L; 299L; (-400L); (-500L); 300L; 14L; 700L; (-800L); (-900L); 1000L; 75L; (-500L); 300L] true
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 [0L; 1L; 2L; 3L; 4L; 5L; (-41L); (-20L); (-30L); 10L; 20L; 30L] true
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 [0L; (-1L); 0L; 0L; (-20L); 0L; 0L; (-14L); 0L; 0L] true
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 [25L; (-20L); (-12L); 9L; 7L; (-5L); 33L; (-6L); 9L; (-5L); 2L; 9L] true
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 [100L; 200L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L] true
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 [100L; 200L; 300L; (-400L); 74L; (-500L); (-600L); 700L; (-800L); 1000L; (-50L); 75L; 75L] true
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 [25L; (-20L); 8L; 0L; (-12L); 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; 14L; 25L] true
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 [0L; 0L; 0L; 0L; 0L; (-1L); (-12L); 0L; 0L; 1L; 0L] true
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 [200L; 300L; (-399L); (-500L); 300L; 14L; 700L; (-800L); (-900L); 1000L; 75L; (-500L); 1000L] true
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 [10L; 200L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-41L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 7L; 100L] true
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 [100L; 200L; 300L; (-400L); (-500L); 300L; 10L; 700L; (-800L); (-900L); 1000L; 75L; (-500L); 300L] true
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 [25L; (-20L); 8L; 7L; 3L; 33L; (-6L); 9L; (-5L)] true
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 [(-12L); (-200L); 300L; (-400L); (-1L); 0L; (-3L); 4L; (-1L); 300L] true
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 700L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L; 700L] true
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 [100L; (-199L); 300L; (-199L); (-400L); (-1L); 2L; (-3L); 4L] true
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 [10L; 12L; 13L; 14L; (-2L); (-3L); 12L; (-4L); 11L] false
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 [100L; 200L; 300L; (-400L); (-500L); (-601L); 700L; (-800L); 1000L; (-50L); 75L; 75L] true
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 [25L; (-20L); (-12L); 9L; 7L; (-5L); 33L; (-6L); 9L; (-5L); 2L; 9L; (-20L)] true
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 [1L; 2L; 3L; 4L; 5L; 6L; 7L; (-13L); 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 2L; (-14L); 1L; 6L] true
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 [200L; (-399L); (-500L); 300L; 14L; 700L; (-800L); (-900L); 1000L; 75L; (-500L)] true
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 [100L; 200L; 299L; (-400L); (-500L); 300L; 14L; 700L; (-800L); (-900L); 1000L; 75L; (-500L); 300L; 700L] true
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 [11L; 13L; 14L; (-2L); (-3L); (-4L); (-8L)] true
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 [25L; (-20L); 8L; (-5L); 33L; (-6L); 14L; 9L; 34L; 14L; (-50L); (-20L); 9L; (-50L)] true
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 [0L; 1L; 2L; 3L; 4L; 5L; (-41L); (-20L); (-30L); 10L; 20L; 29L] true
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 [(-70L); (-200L); 300L; (-400L); (-1L); 2L; 0L; (-3L); 4L; (-1L)] true
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 [25L; 8L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-50L); (-20L)] true
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 [100L; 200L; 300L; (-400L); (-500L); 300L; 14L; 700L; (-800L); (-900L); 1000L; 75L; (-500L); 300L; (-500L)] true
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 [0L; 1L; 1000L; 25L; 4L; 5L; 0L; (-20L); (-30L); 20L; 30L; 0L] true
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 [25L; (-20L); 8L; 0L; (-12L); 7L; (-5L); 33L; (-6L); 9L; 14L; 14L; 25L] true
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 [25L; 8L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-50L); (-20L); 8L] true
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 [0L; 1L; 1000L; 25L; 4L; 5L; 0L; (-20L); (-30L); 20L; 30L; (-199L); 0L] true
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 [25L; (-20L); 8L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-51L); (-20L); 9L; 33L; (-20L)] true
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-80L); (-90L); 100L; 200L; 700L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L; 700L] true
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-15L); 2L] true
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 700L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L; 700L; (-900L); (-70L)] true
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-40L); 10L; (-10L); (-12L); (-13L); (-2L); 2L; (-15L); 1L; (-10L)] true
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 [(-20L); 8L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-50L); (-20L); (-20L); 9L] false
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-15L); 2L; (-11L)] true
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 [0L; 0L; 0L; 0L; (-12L); 0L; 0L; 0L; 0L] true
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 [1L; 2L; 3L; 4L; 5L; 6L; (-13L); 8L; 9L; 10L; (-11L); (-12L); (-13L); 2L; 1L; 2L; 4L] true
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 [100L; 300L; (-400L); (-1L); (-400L); 4L] true
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 [100L; 300L; (-400L); (-400L); 4L; 100L] true
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-80L); (-90L); 100L; 200L; 700L; 300L; (-400L); (-500L); (-600L); (-800L); (-900L); 1000L; (-50L); 75L; 700L] true
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 [1L; 2L; (-3L); (-4L); 6L; (-7L); (-8L); 9L; 10L; (-11L); (-12L); (-7L)] true
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 [25L; (-20L); 8L; (-5L); 1L; 33L; (-6L); 14L; 9L; 14L; (-50L); (-20L)] true
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 [200L; 300L; (-399L); (-500L); 300L; 14L; 700L; 299L; (-900L); 1000L; 75L; (-500L); 1000L] true
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 [100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); 1000L; (-50L); 75L] true
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 [(-12L); (-200L); 300L; (-1L); 0L; (-3L); 4L; (-1L); 300L] true
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 [26L; 32L; (-20L); 8L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-50L); (-20L); (-20L)] true
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 [25L; (-12L); (-200L); 300L; (-400L); (-1L); 2L; 0L; (-3L); 4L; (-1L)] true
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 [10L; 12L; 13L; 14L; (-2L); (-3L); 12L; (-4L); 11L; (-2L)] false
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 [100L; 300L; (-400L); 2L; (-3L); 4L] true
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 [200L; 300L; (-399L); (-500L); 300L; 14L; 700L; 301L; (-800L); (-900L); 1000L; 75L; (-500L); 300L] true
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 [100L; 300L; (-400L); (-3L); 4L] true
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-13L); (-7L); (-14L); (-15L); 2L; (-11L)] true
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; 9L; 33L] true
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 [100L; 200L; 300L; 74L; (-500L); (-600L); 700L; (-800L); 1000L; (-50L); 75L; 75L; (-800L)] true
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 [(-12L); (-200L); 300L; (-400L); (-1L); 0L; (-3L); (-1L); 300L] false
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 [0L; 0L; 0L; (-20L); 0L; (-7L); 0L; 0L] true
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 [100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); 1000L; (-50L); 75L; 75L; (-800L)] true
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-40L); 10L; (-10L); (-12L); (-13L); (-2L); 2L; (-14L); 1L] true
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 [0L; 0L; (-20L); 0L; (-40L); (-7L); 0L; 0L; 0L] true
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 [201L; 300L; (-399L); (-500L); 300L; 14L; 700L; (-800L); (-900L); 1000L; 75L; (-500L); 1000L] true
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 [200L; 300L; (-400L); (-500L); 300L; 14L; 700L; (-800L); (-900L); 1000L; 75L] true
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 [201L; 300L; (-399L); (-500L); 300L; 14L; 700L; (-800L); (-900L); 1000L; 75L; (-500L); 1000L; (-500L)] true
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 [10L; 12L; 13L; 14L; (-2L); (-3L); (-4L); (-2L)] false
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 [1L; 2L; 3L; 4L; 5L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-15L); 2L] true
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 [0L; 1L; 1000L; 25L; 4L; 5L; 0L; (-20L); (-30L); 20L; 30L; (-12L); (-199L); 0L; 0L] true
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 [0L; 1L; 2L; 3L; 4L; 5L; (-41L); (-20L); (-2L); (-30L); 10L; 20L; 29L] true
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-13L); 2L; (-15L); 1L; (-12L); (-11L); 2L; (-12L)] true
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 [(-2L); 11L; 12L; 13L; 14L; (-2L); (-3L); 14L; (-4L); 11L; 11L] false
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; (-60L); 9L] true
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 [100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L; (-50L)] true
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-40L); 10L; 2L; (-11L); (-12L); (-13L); 2L; (-14L); 1L; 2L] true
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 [200L; 300L; 74L; (-500L); (-600L); 700L; (-800L); 1000L; (-50L); 75L; 75L; (-800L)] true
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 [200L; 300L; (-399L); (-500L); 14L; 700L; 299L; (-900L); 1000L; 75L; (-500L); 1000L] true
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 [10L; 200L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-600L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 7L; 100L] true
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 [0L; 1L; 2L; 3L; 4L; 5L; (-10L); (-20L); (-30L); 10L; 20L; 30L; (-10L); (-30L); 10L; 4L] true
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 [10L; 12L; 13L; 14L; (-2L); (-3L); 11L; 12L; (-4L); 11L; (-3L)] false
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 [0L; 0L; 0L; 0L; 0L; (-1L); (-12L); 0L; (-1L); 0L; 0L; 0L] true
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 [10L; 12L; 13L; 14L; (-2L); (-3L); (-4L); 3L; 11L; 75L] false
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 [10L; (-14L); 12L; 13L; 14L; (-2L); (-3L); 12L; (-4L); 11L; 13L] false
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 [100L; (-200L); 300L; (-1L); (-3L); 300L; (-10L); (-1L)] false
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 [0L; 1L; 2L; 3L; 4L; 5L; (-10L); (-20L); (-30L); 10L; 20L; 30L; (-10L); (-30L); 10L; 4L; 20L] true
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 [100L; 200L; 300L; (-400L); (-600L); (-400L); 700L; (-800L); (-900L); 1000L; (-50L); 75L] true
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 [1L; 2L; 3L; 199L; 4L; 5L; 6L; 7L; (-13L); 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 2L; (-14L); 2L] true
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 [0L; 1L; 2L; 3L; 4L; 5L; (-10L); (-20L); (-30L); 20L; 30L; (-10L); (-30L); 10L; 4L] true
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 [25L; (-20L); 8L; (-5L); 33L; (-6L); 14L; 2L; 34L; 14L; (-50L); (-20L); 9L; (-50L)] true
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 [0L; 1L; 2L; 3L; 4L; 5L; (-41L); (-20L); (-2L); (-30L); 10L; 20L; 29L; 29L] true
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 [(-2L); 11L; 12L; 13L; 14L; (-2L); (-3L); 14L; (-4L); 11L] false
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 [25L; (-20L); 8L; 8L; (-5L); 33L; (-6L); 14L; 9L; 14L] true
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 [10L; 12L; 13L; 14L; (-2L); (-4L); 11L; 75L] false
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 [0L; 1L; 2L; 2L; 4L; 5L; (-10L); (-20L); (-30L); 10L; 20L; 30L] true
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 [200L; (-399L); (-500L); 300L; (-50L); 700L; (-800L); 199L; (-900L); 1000L; 75L; (-500L)] true
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 [25L; (-20L); 0L; (-12L); 7L; (-5L); 33L; (-6L); 9L; 14L; 14L; 25L; 25L] true
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 [0L; 0L; 0L; (-20L); 0L; 0L; (-40L); (-7L); 0L; 0L; 0L; 0L] true
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 [(-12L); (-200L); 301L; (-400L); (-1L); 0L; (-3L); 4L; (-1L); 300L] true
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 [25L; (-20L); 8L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-20L); 9L; 33L; (-20L); 25L] true
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 [0L; 1L; 2L; 3L; 4L; 5L; (-10L); (-20L); (-30L); 2L; 10L; 20L; 30L; (-10L); (-30L); 10L; 4L; 20L] true
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 [100L; (-200L); 300L; (-1L); 2L; (-3L); 300L; 4L; 100L] true
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 [25L; (-20L); 8L; (-6L); 0L; (-4L); 7L; (-5L); 200L; (-6L); 14L; 9L; 14L] true
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 [10L; 12L; 13L; 14L; (-2L); (-3L); 12L; (-4L); 11L; (-8L); 13L] true
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 [100L; 300L; (-400L); 14L; (-3L); 4L] true
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 [1L; 2L; 3L; 4L; 0L; (-5L); (-6L); (-10L); (-40L); 8L; 3L; (-40L)] true
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 [25L; (-20L); 8L; (-5L); 1L; 33L; 7L; 14L; 9L; 14L; (-50L); (-20L)] true
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 [(-12L); (-200L); 300L; (-400L); (-1L); 0L; (-200L); (-3L); 4L; (-1L); 300L] true
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 [25L; (-20L); 8L; 13L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-50L); (-20L); 9L] true
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 [100L; 200L; 74L; (-500L); (-600L); 700L; (-800L); 6L; 1000L; (-50L); 99L; 75L; 75L; (-800L); 200L] true
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 [0L; (-1L); 0L; (-20L); 0L; 0L; (-15L); 0L; 0L] true
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 [25L; (-20L); 9L; 74L; (-5L); 33L; (-6L); 14L; 4L; 9L; 14L] true
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 [25L; 8L; 0L; (-12L); 7L; (-5L); 33L; (-6L); 14L; 14L; 25L] false
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 [10L; 100L; 199L; 20L; (-400L); (-500L); 300L; 14L; 700L; 9L; (-800L); 1000L; 75L] true
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 [1L; 2L; 3L; 4L; (-5L); (-6L); 34L; (-10L); 7L] true
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 2L; (-39L); (-15L); 1L] true
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 [100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); 1000L; (-50L); 75L; (-800L)] true
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 [0L; 0L; 0L; (-20L); 0L; 0L; (-40L); (-7L); 1L; 0L; 0L] true
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 [10L; 11L; 13L; 14L; (-2L); (-3L); 12L; (-4L); 11L; (-2L); 12L] false
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 700L; 300L; 76L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L; 700L; (-40L)] true
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 [(-600L); (-20L); (-30L); 8L; 7L; 34L; (-6L); 9L; 8L] false
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 [0L; 13L; 2L; 3L; 4L; 5L; (-10L); (-20L); (-30L); 20L; 30L; (-10L); (-30L); 10L; 4L] true
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); (-500L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L; (-500L)] true
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 [1L; 2L; 3L; 4L; 5L; 6L; 7L; (-13L); 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 2L; 1L; 2L; 6L] true
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 [1L; 2L; 3L; 4L; (-5L); (-6L); 34L; (-10L); 7L; (-6L)] true
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 [25L; 8L; 7L; (-5L); 33L; 14L; 9L] false
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 [100L; 200L; 300L; 74L; (-500L); (-600L); 700L; (-800L); 1000L; 75L; 75L; (-800L)] true
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-69L); (-80L); (-90L); 100L; 200L; 700L; 300L; 76L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L; 700L; (-40L)] true
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 [0L; 1L; 2L; 3L; 4L; (-10L); (-20L); (-31L); 9L; 20L; 2L; 30L] true
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 [0L; (-1L); 0L; 0L; (-20L); 0L; (-14L); 0L; (-14L); 0L; 0L] true
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 [25L; (-20L); 8L; 8L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-5L)] true
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 [100L; 300L; (-400L); (-1L); 2L; (-3L); (-400L); 4L] true
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 [100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); 1000L; (-50L); 75L; 75L; (-800L); (-50L)] true
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 [200L; 300L; (-400L); (-500L); 300L; 14L; (-800L); (-900L); 1000L; 75L] true
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 [(-70L); (-200L); 300L; (-400L); (-1L); 2L; 0L; (-3L); 4L] true
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 [(-600L); (-20L); (-30L); 8L; 7L; 34L; (-6L); 9L; 8L; 8L] false
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 [25L; 5L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; (-60L); 9L] true
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 [0L; 1L; 2L; 3L; 4L; (-10L); (-20L); (-31L); 9L; 20L; 2L] true
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 [100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; 4L; 1000L; (-50L); 25L; (-800L); 100L] true
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 700L; 300L; (-400L); (-600L); 700L; (-800L); (-900L); 999L; (-50L); 75L; 700L; (-900L); (-70L)] true
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 [10L; 200L; 20L; 30L; (-40L); (-41L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); 10L; (-900L); 1000L; (-50L); 100L] true
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 [25L; 5L; (-20L); 8L; 7L; (-5L); 33L; (-6L); (-10L); (-60L); 9L] true
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 [25L; (-20L); 8L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-20L); 9L; 33L; 25L; 14L] true
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 [200L; 299L; (-399L); (-500L); 300L; (-10L); 301L; (-800L); (-900L); 1000L; 75L; (-500L); 300L] true
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 [1L; 2L; 3L; 4L; (-5L); (-6L); 34L; (-10L); (-6L); (-6L)] true
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 [1L; (-30L); 3L; 4L; 5L; 6L; (-13L); 8L; 9L; 10L; (-11L); (-12L); (-13L); 2L; 1L; 2L; 4L] true
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 [100L; (-200L); 300L; (-1L); (-3L); (-10L); (-11L); (-1L)] false
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 [200L; 300L; (-399L); (-500L); 300L; 14L; 700L; 301L; (-800L); (-900L); 1000L; 75L; (-500L); 300L; (-800L)] true
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 [26L; (-6L); 32L; (-20L); 8L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-50L); (-20L); (-20L)] true
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 [(-2L); 11L; (-11L); 13L; 14L; (-2L); (-3L); 14L; (-4L); 11L; 11L; 14L] true
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 [1L; 2L; (-3L); (-4L); 5L; (-7L); (-8L); 9L; 10L; (-11L); (-12L); (-8L)] true
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 [100L; (-40L); (-400L); (-1L); 2L; 2L; (-3L); 4L; 4L] true
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 [0L; 1L; 2L; 3L; 4L; 5L; (-10L); (-20L); (-30L); 10L; 20L; 30L; (-10L); (-30L); 10L; 7L; 75L] true
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 [25L; (-20L); 8L; (-5L); 100L; 33L; (-6L); 14L; 9L; 13L; (-50L); 9L; (-20L); 14L] true
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 [25L; (-20L); 8L; 7L; 33L; (-2L); (-7L)] false
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 [0L; 0L; 0L; (-20L); 0L; (-7L); 0L; 0L; 0L] true
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 [0L; 1L; 2L; 3L; 1L; 4L; 5L; (-41L); (-20L); (-2L); (-30L); 20L; 29L; 29L] true
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L; (-60L)] true
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 [0L; 1L; 25L; 3L; 4L; 5L; (-1L); (-10L); (-20L); 20L; (-30L); 10L; 20L; 30L] true
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-40L); 10L; (-11L); (-12L); (-90L); 1L; (-13L); 1L; (-15L); 1L; (-40L)] true
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 [(-20L); (-5L); 33L; (-6L); 14L; 9L; 14L; (-20L); (-20L); 9L] false
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 [0L; (-1L); 0L; 0L; (-20L); 0L; 0L; 1L; (-14L); 0L; 0L] true
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 [1L; 2L; 3L; 4L; (-800L); 5L; 6L; 7L; (-13L); 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 2L; 1L; 2L; 6L] true
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 [(-12L); (-200L); 300L; (-1L); (-1L); (-3L); 4L; (-1L)] true
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 [100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 999L; (-50L); 75L; 75L] true
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 [1L; 2L; 3L; 5L; (-5L); (-6L); 34L; (-10L); 7L] true
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 [0L; 1L; 25L; 3L; 4L; 5L; (-9L); (-20L); (-30L); 10L; 20L; 30L; 4L] true
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 [0L; 0L; 0L; (-20L); 0L; 0L; 0L; 0L] true
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 [25L; 8L; 0L; (-12L); 7L; (-5L); (-6L); 14L; 14L; 25L; 7L] false
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 [100L; 300L; 5L; (-400L); 0L; (-1L); 4L] true
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 [10L; 200L; 20L; 30L; (-40L); (-399L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 100L] true
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 [25L; (-20L); 8L; (-5L); 9L; 33L; (-6L); 14L; 9L; 34L; 14L; (-50L); (-20L); 9L; (-50L)] true
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 [200L; 300L; (-399L); (-500L); 300L; 14L; 700L; 301L; (-800L); (-900L); 1000L; (-500L); 300L; (-800L); (-900L)] true
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; 3L; (-12L); (-13L); 2L; (-15L); 1L; (-12L); 2L; 3L] true
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 [(-12L); (-200L); 300L; (-1L); (-3L); 4L; (-1L); 300L; (-12L)] true
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 [25L; (-20L); 8L; 7L; (-5L); 33L; 14L; 9L; 8L] true
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 [100L; (-200L); 300L; (-400L); (-1L); 2L; 0L; 4L; (-1L)] true
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 [25L; (-20L); 8L; 0L; 7L; (-5L); 33L; (-6L); 14L; 9L; 14L; 8L; (-5L)] true
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 [100L; (-200L); 300L; (-3L); (-1L); 201L; 2L; (-3L); 300L; 4L; 100L] true
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 [100L; (-200L); 300L; 2L; (-3L); 300L; (-10L)] false
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 [10L; 12L; 13L; (-2L); (-3L); 12L; (-4L); 11L; 12L] false
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 [10L; 100L; 199L; 20L; (-400L); (-500L); 300L; 14L; 700L; 9L; (-800L); 1000L; 75L; 20L] true
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 [200L; 300L; (-399L); (-500L); 300L; 14L; 700L; (-800L); (-900L); 1000L; 75L; (-500L); (-501L); (-800L); 14L] true
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 [25L; 5L; (-20L); 7L; (-5L); 33L; (-6L); 14L; (-60L); 9L] true
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 [0L; 0L; 0L; (-6L); 0L; 0L; 0L; (-12L); 0L; 0L; 0L; 0L] true
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L; 200L] true
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 [(-600L); (-20L); (-30L); 8L; 7L; 34L; (-6L); 9L; 8L; 34L] false
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 [0L; (-1L); 0L; 0L; (-20L); 100L; 0L; 0L; (-14L); 0L; 0L] true
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 [100L; 200L; 300L; (-400L); (-500L); (-601L); 700L; (-800L); 1000L; (-50L); 75L; (-49L); 75L] true
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 [(-70L); (-200L); 300L; (-400L); (-1L); (-69L); 0L; (-3L); 4L; 300L; (-1L)] true
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 [1L; (-800L); 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 2L; (-14L); 1L; 2L] true
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 [(-399L); 7L; (-5L); 33L; (-6L); 14L; 9L; 14L] false
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-40L); 10L; (-11L); (-12L); (-90L); 1L; (-13L); 1L; 1L; (-40L)] true
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 [0L; 0L; 0L; 0L; 0L; (-1L); (-12L); (-1L); 0L; 0L; 0L] true
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 [1L; 2L; 2L; (-4L); 6L; (-7L); (-9L); 9L; 10L; (-11L); (-12L)] true
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 [25L; (-20L); 7L; (-5L); 33L; (-6L); 14L; 2L; 34L; 14L; (-50L); (-20L); 9L; (-50L)] true
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 [(-20L); (-5L); 33L; (-6L); 14L; 9L; 14L; (-20L); (-20L); 9L; (-20L)] false
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 [(-20L); 8L; 7L; (-5L); 33L; 14L; 9L] false
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 [10L; 200L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; (-400L); (-41L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 7L; 100L] true
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 [25L; (-20L); 7L; (-5L); 33L; (-6L); (-10L); (-60L); 9L; (-60L)] true
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 [1L; (-10L); 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-16L); 2L] true
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 [(-20L); 8L; 7L; (-5L); 33L; 14L; 9L; 33L] false
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 [0L; 76L; 25L; 3L; 4L; 5L; (-1L); (-10L); (-20L); 20L; (-30L); 10L; 20L; 30L] true
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 [(-399L); (-5L); 33L; (-6L); 14L; 9L; 14L] false
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 700L; 300L; (-400L); (-600L); 700L; (-800L); (-900L); 999L; (-50L); 75L; 700L; (-900L); (-70L); 700L] true
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 [10L; (-14L); 12L; 13L; (-69L); 14L; (-2L); (-3L); 12L; (-4L); 11L; 13L] false
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 [0L; 0L; 0L; (-19L); 0L; (-7L); 0L; 0L; 0L] true
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 [7L; (-20L); 8L; 7L; 200L; (-5L); (-6L); 14L; 9L; 14L] false
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 [0L; 1L; 2L; 3L; 4L; 5L; (-10L); (-20L); (-30L); 10L; 20L; 30L; (-10L); (-30L); 10L; 4L; 1L] true
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 [25L; (-20L); 8L; (-5L); 33L; 14L; 9L; 26L; 14L; (-20L); 9L; 33L; (-20L); 25L] true
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 [10L; 200L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-600L); (-80L); (-90L); 100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 7L; 100L; (-50L)] true
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 700L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1001L; (-50L); 75L; 700L; (-900L); 13L; (-70L)] true
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-40L); 9L; 10L; (-10L); (-12L); (-13L); (-2L); 2L; (-15L); 1L; (-10L)] true
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 [0L; 0L; 0L; 0L; 0L; 0L; 0L; 0L] true
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 [25L; 5L; (-20L); 8L; 7L; (-5L); 33L; (-6L); (-60L); 9L] true
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 [10L; 12L; 13L; (-2L); (-3L); 12L; (-4L); 11L; 11L; (-2L)] false
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 [(-2L); 11L; 15L; 12L; 13L; 14L; (-2L); (-3L); 14L; (-4L); 11L] false
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 [100L; 200L; 300L; 74L; (-500L); (-600L); 700L; (-800L); 1000L; (-50L); 75L; 75L; (-800L); 300L] true
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 [25L; (-20L); 26L; 13L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-50L); (-20L); 9L] true
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 [1L; (-10L); 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-16L); (-13L)] true
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 [1L; 2L; (-3L); (-4L); 5L; 6L; (-7L); (-8L); 9L; 100L; (-11L); (-8L)] true
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 [1L; 2L; 3L; 4L; (-5L); (-6L); 34L; (-15L); (-10L); 7L; (-6L)] true
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 [1L; 2L; 3L; 4L; 5L; 7L; 8L; 9L; (-40L); 10L; (-11L); (-12L); (-90L); 1L; (-13L); 2L; (-15L); 1L] true
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 [200L; 300L; (-399L); (-500L); 14L; 700L; 299L; (-900L); 1000L; 75L; (-500L); 1000L; (-500L)] true
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 [100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L; 100L] true
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 [(-70L); (-200L); 300L; (-400L); (-2L); (-1L); 2L; 0L; (-3L); 4L; (-1L)] true
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 [24L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; 9L] false
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 [100L; 300L; (-400L); (-400L); 4L; 100L; 100L] true
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 [25L; (-20L); 8L; 7L; 3L; 33L; (-6L); 9L; (-5L); (-20L); 3L] true
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 [25L; (-20L); 8L; (-5L); 33L; (-6L); 14L; 2L; 34L; 14L; (-50L); (-20L); (-19L); 9L; (-50L)] true
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 [1L; 2L; 3L; 4L; 5L; 6L; 8L; 8L; 9L; (-40L); 10L; (-11L); (-12L); (-90L); 1L; (-13L); 1L; 1L; (-40L)] true
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 [25L; (-20L); 7L; 33L; (-2L); (-7L)] false
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 [1L; 2L; (-13L); 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 2L; (-6L); 3L; 1L; 2L] true
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 [100L; 300L; (-400L); (-400L); 4L; 100L; 300L] true
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 [1L; (-4L); 2L; 3L; 5L; (-5L); (-6L); 34L; 7L; (-10L); 7L; (-10L)] true
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 [100L; 200L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L; (-50L)] true
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 [100L; 200L; 299L; (-400L); (-500L); 300L; 14L; 700L; (-800L); (-900L); 1000L; 75L; (-500L); (-30L); 300L; 700L] true
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 [300L; (-400L); (-500L); 300L; 14L; 700L; (-800L); (-900L); 1000L; 75L; 1000L] false
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 [100L; 200L; 300L; 201L; (-400L); (-500L); (-600L); 700L; (-800L); 1000L; (-50L); 75L; 75L; 200L] true
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 [0L; (-1L); 0L; 0L; (-20L); 0L; 0L; 1L; (-14L); 0L; 0L; (-14L)] true
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 [25L; 5L; (-20L); 7L; (-5L); 75L; 33L; (-6L); 14L; (-60L); 9L] true
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 [25L; (-20L); 8L; 7L; (-5L); (-50L); 14L; 9L] true
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 [100L; 200L; 300L; (-400L); (-500L); (-601L); 700L; (-800L); 1000L; (-50L); 75L; 75L; (-800L)] true
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 [100L; 300L; (-400L); (-500L); (-600L); 700L; 4L; 1000L; (-50L); 25L; (-800L); 100L] true
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-40L); 10L; (-11L); (-12L); 2L; (-14L); 1L; 2L; 9L] true
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 [(-12L); (-200L); 301L; (-400L); (-1L); 0L; 4L; (-1L); 300L] false
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 [0L] false
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 [1L; 2L; 3L; 4L; 5L; 6L; 7L; (-13L); 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 2L; 1L; 2L; 6L; 8L] true
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 [0L; 1L; 2L; 3L; 4L; 5L; (-41L); (-20L); (-2L); (-30L); 10L; 20L; 29L; 29L; 3L] true
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 [0L; 1L; 2L; 3L; 4L; 5L; (-10L); (-20L); (-30L); 2L; (-2L); 20L; 30L; (-10L); (-30L); 10L; 4L; 20L] true
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 [10L; 12L; 13L; 199L; (-2L); 12L; (-3L); 12L; (-4L); 11L; 12L] false
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 [1L; 2L; 3L; 5L; 6L; 7L; 8L; 9L; (-40L); 9L; 10L; (-10L); (-12L); (-13L); (-2L); 2L; (-15L); 1L; (-10L)] true
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 [0L; 1L; 2L; 3L; 4L; 5L; (-10L); (-30L); 10L; 20L; 30L; (-10L)] true
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 [(-12L); 25L; (-20L); (-12L); 9L; 7L; (-5L); 33L; (-6L); 9L; (-5L); 2L; 10L; (-20L)] true
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 [1L; 2L; 2L; (-4L); 6L; (-7L); (-8L); 9L; (-14L); (-11L); (-12L); (-7L)] true
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 700L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1001L; (-50L); 75L; 700L; (-900L); 13L; (-70L); (-900L)] true
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 [0L; 0L; 0L; 0L; (-1L); (-12L); 0L; (-1L); 0L; 0L; 0L] true
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 [10L; 11L; 13L; 10L; 14L; (-2L); (-3L); 12L; (-4L); 11L; (-2L); 12L] false
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 [0L; (-1L); 1L; 0L; 0L; (-20L); 0L; 0L; 1L; (-14L); 0L; 0L] true
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 [0L; 1L; 2L; 3L; 4L; 5L; (-10L); (-30L); 10L; 20L; 31L; 30L; (-10L)] true
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 [10L; (-601L); 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 700L; 300L; (-400L); (-600L); 700L; (-900L); 999L; (-50L); 75L; 700L; (-900L); (-70L); 700L; (-70L)] true
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 [2L; 3L; 4L; 5L; 6L; 7L; (-13L); 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 2L; 1L; 2L; 6L] true
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); (-1L); 4L; 9L; 14L; 33L] true
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 [1L; 2L; 3L; 5L; (-3L); 6L; 7L; 8L; 9L; (-40L); 9L; 10L; (-10L); (-12L); (-12L); (-2L); 2L; (-15L); 1L; (-10L)] true
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 [100L; 200L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; 75L; 100L] true
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-90L); 1L; (-13L); 1L; 1L; (-40L)] true
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 [1L; 2L; 3L; 4L; 5L; 6L; 7L; (-13L); 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 1L; 2L] true
    printfn "ok 949 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 950 [(-12L); (-200L); 300L; (-400L); (-1L); 0L; (-3L); 4L; (-1L)] true
    printfn "ok 950 HEP_OK_TOKEN"
    check 951 [25L; (-20L); 8L; 7L; (-5L); 33L; 14L; 10L; 9L] true
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 [0L; 0L; (-20L); 0L; 0L; (-40L); (-7L); 1L; 0L; 0L] true
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 [100L; 199L; 20L; (-400L); (-500L); 300L; 14L; 700L; 9L; (-800L); 1000L; 75L; 20L] true
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 [25L; 12L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; 9L] true
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 [1001L; 1L; 2L; 3L; 4L; 5L; (-41L); (-20L); (-30L); 10L; 20L; 29L] true
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 [1L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-15L); 2L] true
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 [(-200L); 300L; (-1L); 2L; (-3L); 300L; (-10L)] false
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 [0L; 1L; 1001L; 1000L; 25L; 4L; 5L; 0L; (-20L); (-30L); 20L; 30L; (-12L); (-199L); 0L; 0L] true
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 [100L; 300L; (-400L); (-400L); 4L; 100L; 100L; (-400L); (-400L)] true
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 [10L; 20L; 30L; (-40L); (-50L); (-60L); (-80L); (-90L); 200L; 700L; 300L; (-400L); (-500L); (-600L); 700L; (-800L); (-900L); 1000L; (-50L); 75L; (-50L)] true
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 [0L; (-1L); 0L; (-20L); 0L; 0L; 1L; (-14L); 0L; 0L] true
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 [25L; 8L; 0L; 1L; 7L; 33L; (-6L); 14L] false
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 [(-12L); 25L; (-20L); (-12L); 7L; (-5L); 33L; (-6L); 9L; (-5L); 2L; 10L; (-20L)] true
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 [10L; (-601L); 20L; 30L; (-40L); (-50L); (-60L); (-70L); (-80L); (-90L); 100L; 200L; 700L; 300L; (-400L); (-600L); 700L; (-900L); 999L; (-50L); 75L; 700L; (-900L); (-70L); 700L; (-70L); 300L] true
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 [1L; 2L; 3L; 4L; 5L; 7L; 8L; 9L; (-40L); 10L; (-10L); (-12L); (-600L); (-2L); 2L; (-15L); 1L; (-10L); (-600L)] true
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-40L); 10L; (-10L); (-12L); (-13L); (-2L); 2L; (-15L); 1L; (-10L); (-13L)] true
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 [200L; (-400L); (-500L); 300L; 14L; 700L; (-800L); (-900L); 1000L; 75L; (-500L)] true
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 [(-80L); (-199L); 300L; (-199L); (-400L); (-1L); 2L; 7L; (-3L); 4L] true
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 [0L; 0L; 0L; (-20L); 0L; 0L; (-15L); 0L; 0L] true
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 [25L; 12L; (-20L); 8L; 7L; (-5L); 33L; 0L; (-6L); 14L; 9L] true
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 [1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-13L); 2L; (-15L); 4L; 1L; (-12L); 2L; (-12L)] true
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 [(-60L); 100L; (-40L); (-400L); 5L; 3L; (-1L); 2L; (-3L); (-13L); 4L] true
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 [25L; (-20L); 8L; 7L; (-5L); 33L; (-6L); 14L; (-60L); 9L; 7L] true
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 [0L; 0L; (-20L); 0L; 0L; (-14L); 0L; (-11L); (-11L)] true
    printfn "ok 974 HEP_OK_TOKEN"
    check 975 [(-2L); 11L; (-11L); 13L; 14L; (-2L); (-3L); 14L; (-4L); 11L; 11L; 14L; 11L] true
    printfn "ok 975 HEP_OK_TOKEN"
    check 976 [2L; 3L; 4L; 5L; 6L; 6L; (-13L); 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 2L; 1L; 2L; 6L] true
    printfn "ok 976 HEP_OK_TOKEN"
    check 977 [7L; 14L; (-20L); 8L; 7L; 199L; (-5L); (-6L); 31L; 14L; 9L; 14L] false
    printfn "ok 977 HEP_OK_TOKEN"
    check 978 [25L; (-12L); (-200L); 300L; (-400L); (-1L); 2L; 0L; 11L; 4L; (-1L)] true
    printfn "ok 978 HEP_OK_TOKEN"
    check 979 [1L; 2L; (-13L); 3L; 4L; 5L; 6L; 7L; 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 2L; (-6L); 4L; 1L; 2L; 1L] true
    printfn "ok 979 HEP_OK_TOKEN"
    check 980 [1L; (-10L); 2L; 3L; 5L; 4L; 5L; 6L; 7L; 8L; 9L; 10L; (-11L); (-12L); (-13L); (-14L); (-16L); (-13L); 9L] true
    printfn "ok 980 HEP_OK_TOKEN"
    check 981 [100L; (-40L); (-400L); (-1L); 2L; 2L; (-3L); 4L; 4L; 2L] true
    printfn "ok 981 HEP_OK_TOKEN"
    check 982 [1L; 2L; 3L; 4L; (-13L); 5L; 6L; 7L; (-13L); 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 2L; (-14L); 1L; 2L] true
    printfn "ok 982 HEP_OK_TOKEN"
    check 983 [1L; 2L; 3L; 4L; (-5L); (-6L); 34L; (-10L); 7L; (-6L); 7L] true
    printfn "ok 983 HEP_OK_TOKEN"
    check 984 [200L; 300L; 74L; (-500L); (-600L); 700L; (-800L); 1000L; (-50L); 75L; (-801L); 75L; (-800L)] true
    printfn "ok 984 HEP_OK_TOKEN"
    check 985 [25L; (-20L); 8L; (-5L); 1L; 33L; (-6L); 14L; 9L; (-8L); 14L; (-50L); (-20L)] true
    printfn "ok 985 HEP_OK_TOKEN"
    check 986 [1L; 2L; 3L; 4L; 5L; 6L; 7L; (-13L); 8L; 9L; (-40L); 10L; (-11L); (-12L); (-13L); 2L; 1L; 6L] true
    printfn "ok 986 HEP_OK_TOKEN"
    check 987 [25L; (-20L); 8L; 14L; (-5L); 33L; (-6L); 14L; 9L; 14L; (-50L); (-20L); (-20L)] true
    printfn "ok 987 HEP_OK_TOKEN"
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
