module Test

open System
open Solution

let check (c: int) (nums: int64 list) (expected: int64) : unit =
    let result = minSubArraySum nums
    if result <> expected then
        failwithf "case %d: minSubArraySum %A returned %d, expected %d" c nums result expected

let chunk0000 () =
    check 0 [2L; 3L; 4L; 1L; 2L; 4L] (1L)
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 [(-1L); (-2L); (-3L)] ((-6L))
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 [(-1L); (-2L); (-3L); 2L; (-10L)] ((-14L))
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 [(-9999999999999999L)] ((-9999999999999999L))
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 [0L; 10L; 20L; 1000000L] (0L)
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 [(-1L); (-2L); (-3L); 10L; (-5L)] ((-6L))
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 [100L; (-1L); (-2L); (-3L); 10L; (-5L)] ((-6L))
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 [10L; 11L; 13L; 8L; 3L; 4L] (3L)
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 [100L; (-33L); 32L; (-1L); 0L; (-2L)] ((-33L))
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 [(-10L)] ((-10L))
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 [7L] (7L)
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 [1L; (-1L)] ((-1L))
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 [2L; 4L; (-1L); 3L; 5L; (-4L); 1L; (-2L)] ((-5L))
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 [4L; (-4L); (-5L); (-3L); 5L; (-1L); 6L] ((-12L))
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 [(-10L); 5L; 3L; (-2L); 0L; 4L; (-8L)] ((-10L))
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 [2L; 1L; (-3L); 4L; (-1L); 2L; 1L; (-5L); 4L] ((-5L))
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 [(-2L); (-5L); (-8L); (-3L); (-1L); (-2L); (-4L)] ((-25L))
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 [3L; 2L; (-5L); 4L; 1L; (-3L); 2L; (-2L); 5L] ((-5L))
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 [1L; 2L; (-3L); (-4L); 7L; (-6L); 8L; (-10L)] ((-10L))
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 [(-1L); (-2L); (-3L); (-4L)] ((-10L))
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 [(-2L); 3L; (-1L); (-4L); 6L; (-7L); 8L; (-5L)] ((-7L))
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 [(-10L); (-15L); (-20L); (-25L); (-30L)] ((-100L))
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 [(-2L); (-1L); (-4L); 6L; (-7L); 8L; (-5L)] ((-8L))
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 [(-2L); (-1L); (-4L); 6L; (-7L); 8L; (-4L); (-5L)] ((-9L))
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 [(-5L); 4L; (-4L); (-5L); (-3L); 5L; (-1L); 6L] ((-13L))
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 [1L; 2L; (-3L); (-4L); 7L; (-6L); 8L; (-10L); (-6L)] ((-16L))
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 [(-2L); 1L; (-4L); 6L; (-7L); (-4L); (-5L)] ((-16L))
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 [(-2L); 3L; (-1L); (-4L); (-2L); 6L; 8L; (-5L); 8L] ((-7L))
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 [(-2L); 1L; (-4L); 6L; (-7L); (-4L); (-5L); 1L] ((-16L))
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 [(-2L); (-5L); (-8L); (-3L); (-1L); 5L; (-4L)] ((-19L))
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 [3L; 2L; (-5L); 4L; 2L; (-3L); 2L; (-2L); 5L] ((-5L))
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 [3L; 2L; (-5L); 4L; 2L; (-3L); 2L; 5L] ((-5L))
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 [(-10L); 4L; 5L; 3L; (-2L); 0L; 4L; (-8L)] ((-10L))
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 [(-5L); (-8L); (-3L); (-1L); (-2L); (-4L); 6L; (-1L)] ((-23L))
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 [(-2L); 1L; 2L; 6L; (-7L); (-3L); (-5L); 1L; (-2L)] ((-16L))
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 [(-2L); (-5L); (-8L); (-3L); (-1L); (-2L); (-4L); (-3L)] ((-28L))
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 [(-5L); 4L; (-3L); (-5L); (-3L); 5L; (-1L); 6L] ((-12L))
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 [(-2L); (-1L); (-4L); 6L; 7L; (-7L); 8L; (-6L)] ((-7L))
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 [(-2L); 1L; (-4L); 6L; (-7L); (-4L); (-5L); 1L; (-4L)] ((-19L))
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 [1L; 2L; (-3L); 7L; (-6L); 8L; (-10L)] ((-10L))
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 [(-5L); (-8L); (-3L); (-2L); (-4L); 6L; (-1L)] ((-22L))
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 [(-2L); 3L; (-1L); (-4L); 6L; 8L; (-5L); (-2L)] ((-7L))
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 [(-6L); (-5L); 4L; (-3L); (-5L); (-3L); 5L; (-1L); 6L] ((-18L))
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 [1L; 2L; 7L; (-6L); 8L] ((-6L))
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 [(-5L); 2L; 4L; (-1L); 3L; 3L; 5L; (-4L); 1L; (-2L)] ((-5L))
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 [1L; (-3L); 4L; (-1L); 2L; 1L; (-5L); 4L] ((-5L))
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 [(-2L); (-1L); (-4L); 8L; (-5L); (-2L); 6L] ((-7L))
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 [(-3L); (-2L); (-3L); (-4L)] ((-12L))
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 [(-2L); (-5L); 8L; (-8L); (-3L); (-1L); (-2L); 0L; (-4L)] ((-18L))
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 [(-2L); (-5L); 8L; (-8L); (-3L); (-1L); (-2L); (-2L); (-4L)] ((-20L))
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 [(-2L); 1L; (-4L); (-7L); (-4L); (-5L); 1L; (-4L)] ((-24L))
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 [(-8L); (-3L); (-2L); (-4L); 6L; (-1L)] ((-17L))
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 [3L; 2L; (-5L); 4L; 2L; (-3L); 2L; (-1L)] ((-5L))
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 [(-5L); (-1L); (-2L); (-4L); 6L; (-1L); (-1L)] ((-12L))
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 [1L; 2L; (-6L); 8L] ((-6L))
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 [(-5L); (-1L); (-2L); (-2L); (-4L); 6L; (-1L); (-1L)] ((-14L))
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 [(-5L); (-8L); (-3L); (-2L); (-3L); 6L; (-1L)] ((-21L))
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 [(-5L); (-1L); 3L; (-2L); (-4L); 6L; (-1L); (-1L)] ((-9L))
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 [3L; 2L; (-5L); 4L; 1L; (-3L); 1L; (-2L); 5L] ((-5L))
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 [(-2L); 1L; (-4L); 6L; (-7L); 0L; (-4L); (-5L); 1L] ((-16L))
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 [2L; 1L; (-3L); (-1L); 2L; 1L; (-5L); 5L] ((-6L))
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 [(-2L); (-5L); (-8L); (-3L); (-1L); (-2L); (-4L); (-10L); (-3L)] ((-38L))
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 [(-5L); 4L; (-4L); (-5L); (-3L); 5L; (-30L); 6L] ((-38L))
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 [(-15L); 2L; (-3L); (-4L); 7L; 8L; (-10L)] ((-20L))
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 [(-5L); (-4L); (-1L); (-2L); (-4L); 6L; (-1L); (-1L)] ((-16L))
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 [(-2L); 1L; (-4L); 6L; (-10L); 0L; (-4L); (-5L); 1L] ((-19L))
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 [(-2L); 3L; (-4L); (-2L); 6L; 8L; (-5L); 9L; (-1L)] ((-6L))
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 [(-3L); (-4L)] ((-7L))
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 [(-2L); 1L; (-4L); 6L; (-7L); 2L; (-4L); (-5L); 1L; (-4L); (-4L)] ((-21L))
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 [(-2L); 1L; 2L; 6L; (-7L); (-4L); (-3L); (-5L); 1L; (-2L); 2L] ((-20L))
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 [(-3L); (-2L); (-3L); 4L; (-4L)] ((-8L))
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 [3L; 2L; (-5L); 4L; 2L; (-3L); 2L; 5L; 4L] ((-5L))
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 [(-5L); (-8L); (-3L); (-1L); (-2L); (-4L); (-1L)] ((-24L))
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 [2L; 1L; (-3L); (-1L); 2L; 1L; (-5L); 5L; (-1L)] ((-6L))
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 [2L; 1L; 2L; (-3L); (-1L); 1L; (-5L); 5L] ((-8L))
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 [(-5L); (-1L); (-2L); (-4L); 6L; 9L; (-1L)] ((-12L))
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 [(-6L); 6L; 5L; 3L; (-2L); 0L; 4L; (-8L)] ((-8L))
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 [(-5L); 4L; (-30L); (-3L); 5L; (-1L); 6L] ((-34L))
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 [(-8L); (-3L); (-2L); (-4L); 6L; (-1L); (-8L)] ((-20L))
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 [(-2L); 1L; 2L; 6L; (-7L); (-4L); (-3L); (-5L); 1L; (-2L); 2L; 1L] ((-20L))
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 [(-2L); (-4L); 6L; (-7L); (-25L); (-5L); 1L; (-4L)] ((-40L))
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 [(-6L); 6L; 5L; 3L; (-2L); (-3L); 0L; 4L; 3L; (-8L)] ((-8L))
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 [1L; 2L; (-3L); 7L; (-6L); 8L; (-10L); 1L] ((-10L))
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 [(-2L); (-5L); (-8L); (-3L); (-1L); (-2L); (-4L); (-4L)] ((-29L))
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 [(-5L); (-8L); (-3L); (-2L); (-3L); 6L; (-3L); (-1L)] ((-21L))
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 [0L; (-3L); (-2L); (-4L); 6L; (-1L); (-8L); (-8L)] ((-20L))
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 [1L; 2L; (-3L); (-4L); 7L; (-6L); 8L; (-10L); (-6L); (-6L)] ((-22L))
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 [(-2L); (-1L); (-4L); 6L; (-7L); 8L; (-5L); (-2L)] ((-8L))
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 [0L; (-7L); (-2L); (-3L); (-4L)] ((-16L))
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 [1L; (-4L); 6L; (-7L); (-4L); (-5L)] ((-16L))
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 [(-3L); (-5L); (-8L); (-3L); (-2L); (-4L); (-10L); (-3L)] ((-38L))
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 [5L; (-1L); (-2L); (-2L); (-4L); 6L; (-1L); (-1L)] ((-9L))
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 [2L; 4L; (-1L); 3L; 5L; (-4L); 1L; 5L; (-2L)] ((-4L))
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 [3L; 2L; (-5L); 3L; 2L; (-3L); 2L; (-1L)] ((-5L))
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 [2L; 1L; 2L; (-3L); (-1L); 1L; (-5L); 5L; 5L] ((-8L))
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 [(-2L); 3L; (-4L); (-2L); 6L; 8L; (-5L); 9L; (-1L); (-2L)] ((-6L))
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 [(-15L); 2L; (-3L); (-4L); 7L; 8L; (-10L); (-10L); 2L] ((-25L))
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 [(-2L); 3L; (-1L); (-4L); 6L; 8L; (-5L); (-2L); 3L] ((-7L))
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 [(-5L); (-1L); (-2L); (-4L); 6L; (-1L); (-1L); (-1L)] ((-12L))
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 [2L; (-5L); 4L; (-1L); 3L; 5L; (-4L); 1L; (-2L)] ((-5L))
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 [(-3L); (-5L); (-8L); (-3L); (-2L); (-4L); (-10L)] ((-35L))
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 [(-2L); 3L; (-4L); 6L; (-5L); 9L; (-6L); (-2L); 3L] ((-8L))
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 [3L; 2L; (-5L); 4L; 0L; 1L; (-3L); 2L; (-2L); 5L] ((-5L))
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 [(-3L); (-5L); (-8L); (-3L); (-2L); (-4L); (-3L)] ((-28L))
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 [(-7L); (-8L); (-3L); (-2L); (-4L); 6L; (-1L); (-8L); (-3L)] ((-30L))
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 [(-2L); 3L; (-2L); (-4L); 6L; (-7L); 8L; (-5L)] ((-7L))
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 [1L; 3L; 2L; (-3L); 7L; (-6L); 8L; (-10L); 1L; 1L] ((-10L))
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 [(-1L); (-5L); (-1L); (-2L); (-2L); (-4L); 6L; (-1L); (-1L)] ((-15L))
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 [(-5L); (-4L); (-1L); (-2L); (-4L); 6L; (-1L); (-1L); (-4L)] ((-16L))
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 [(-5L); (-4L); (-1L); (-2L); (-4L); 6L; (-3L); (-1L); (-1L)] ((-16L))
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 [(-2L); 3L; (-2L); (-4L); 6L; (-7L); 8L; (-5L); (-7L)] ((-12L))
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 [(-5L); 2L; 4L; (-1L); 3L; 3L; 5L; (-15L); (-4L); 1L; (-2L)] ((-20L))
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-1L))
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L] ((-100L))
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L)] ((-100000L))
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; (-3L); 2L; (-1L)] ((-8L))
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 [(-10L); 20L; (-30L); 40L; (-50L); 60L; (-70L); 80L; (-90L); 100L] ((-90L))
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-1L))
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 [(-1L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-9L); 10L] ((-9L))
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 [10L; (-20L); 30L; (-40L); 50L; (-60L); 70L; (-80L); 90L; (-100L)] ((-100L))
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L)] ((-10L))
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L)] ((-55L))
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 [10L; (-20L); 30L; (-40L); 50L; (-60L); 70L; (-80L); 60L; 90L; (-100L)] ((-100L))
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-2L))
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 [(-39L); 10L; (-20L); 30L; (-40L); 50L; (-60L); (-80L); 60L; 90L; (-100L)] ((-149L))
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-51L); 100L] ((-101L))
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 [(-8L); (-1L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-9L); 10L] ((-13L))
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 9L; (-50L); 100L; 50L] ((-141L))
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 [(-100L); 50L; 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L] ((-100L))
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 2L; 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-39L)] ((-40L))
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 [(-100L); 50L; (-50L); 100L; 50L; (-50L); 100L; (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-51L); 100L] ((-151L))
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); 100L; (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L] ((-100151L))
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; 1L; 2L; (-1L)] ((-8L))
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 [(-100L); 50L; (-50L); 100L; 50L; (-50L); 100L; (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-51L); 100L; (-100L)] ((-151L))
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 [(-1L); (-8L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-9L); 10L] ((-13L))
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-100L); (-9L); 9L; (-10L)] ((-110L))
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 [(-100L); 50L; (-50L); 100L; 50L; (-50L); 100L; (-100L); (-50L); 100L; (-3L); (-100L); 50L; (-50L); 70L; (-100L); 50L; (-51L); 100L; (-100L)] ((-184L))
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 [(-1L); (-8L); 2L; (-3L); 4L; (-5L); (-7L); 8L; (-9L); 10L] ((-19L))
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; 1L; 6L; 2L; (-1L); (-6L)] ((-8L))
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-1L))
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L] ((-100211L))
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L); (-4L)] ((-14L))
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 [1L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-9L); (-1L); 1L; (-1L)] ((-11L))
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 [1L; (-2L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-2L))
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 [(-39L); 10L; (-20L); 30L; (-40L); 50L; (-60L); (-80L); 4L; 90L; (-100L)] ((-155L))
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; 4L; 1L; 6L; 2L; (-1L); (-6L)] ((-8L))
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 [(-1L); 2L; (-3L); 4L; 6L; (-7L); 8L; (-9L); 10L] ((-9L))
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L] ((-100261L))
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L] ((-1L))
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); 1L; 1L; (-1L); 1L; (-1L)] ((-101L))
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-51L); 100L; 100L] ((-101L))
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; 100L] ((-100L))
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; 1L; 2L; 70L; (-1L)] ((-8L))
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L); (-10L)] ((-20L))
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L); 7L] ((-10L))
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 [1L; (-2L); 3L; (-5L); 5L; (-6L); 7L; (-8L); 9L; 4L; 2L; 2L; 70L; (-1L)] ((-8L))
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-6L); 9L; 4L; 1L; 6L; 2L; (-1L); (-6L)] ((-7L))
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); 1L; 0L; 1L; (-1L); 1L; (-1L)] ((-101L))
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L; 50L] ((-100261L))
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 [1L; (-2L); (-4L); 5L; (-6L); 8L; (-8L); 9L; 4L; (-3L); 2L; (-1L)] ((-8L))
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 [1L; (-2L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-3L))
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 49L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-51L); 100L] ((-102L))
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L] ((-100261L))
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L)] ((-1L))
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 [1L; (-2L); 3L; (-4L); 5L; (-6L); (-99L); 7L; (-100L); (-9L); 9L; (-10L); 7L] ((-208L))
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-3L); 2L; (-1L)] ((-8L))
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L)] ((-1L))
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L)] ((-100261L))
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 [(-1L); (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 4L; 4L; 1L; 6L; 2L; (-1L); (-6L)] ((-8L))
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L] ((-1L))
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 [(-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-51L); (-7L)] ((-100158L))
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-90L); (-6L); 9L; 4L; 1L; 6L; 2L; (-1L); (-6L)] ((-96L))
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L] ((-101L))
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 [1L; (-2L); 3L; (-4L); 6L; 5L; (-6L); 7L; (-8L); 9L; 4L; 1L; 2L; 70L; (-1L)] ((-8L))
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 [10L; (-20L); 30L; (-40L); 50L; 1L; 70L; (-80L); 60L; 90L; (-100L)] ((-100L))
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 [1L; (-2L); 3L; (-4L); 5L; (-6L); (-8L); 9L; (-2L); (-10L)] ((-17L))
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L); (-10L); (-10L)] ((-30L))
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 [8L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-90L); (-6L); 9L; 4L; 1L; 6L; 2L; (-1L); (-6L)] ((-96L))
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 [1L; (-2L); 3L; (-4L); 4L; 5L; (-6L); 7L; (-8L); 9L; (-10L); (-4L)] ((-14L))
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 [100000L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; (-3L); 2L; (-1L)] ((-8L))
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 [1L; (-2L); (-4L); (-6L); 8L; (-8L); 9L; 4L; (-3L); 2L; (-1L)] ((-12L))
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L] ((-100211L))
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 [1L; (-2L); 3L; (-30L); 5L; (-6L); 7L; (-8L); 9L; 4L; 4L; 1L; 6L; 2L; (-1L); (-6L)] ((-32L))
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 [(-1L); (-8L); 2L; 4L; 4L; (-5L); 6L; (-7L); 8L; (-9L); 10L] ((-9L))
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L; 50L] ((-100261L))
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L)] ((-2L))
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 10L; 4L; 1L; 2L; 70L; (-1L)] ((-8L))
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-1L)] ((-53L))
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); (-50L); (-100L); (-100000L); 50L; (-51L); 100L] ((-100361L))
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-100000L)] ((-200000L))
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-100000L); (-100000L)] ((-300000L))
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L] ((-1L))
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 [(-100L); 50L; (-50L); 100L; 50L; (-50L); 100L; (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-51L); 100L; (-100L); 100L] ((-151L))
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 [3L; (-2L); 3L; (-4L); 5L; (-6L); (-8L); 9L; (-2L); (-10L)] ((-17L))
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 [(-1L); (-8L); 2L; (-3L); 4L; (-5L); 6L; 5L; (-4L); (-7L); (-8L); 8L; (-9L); 10L] ((-20L))
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L); (-10L); (-8L)] ((-28L))
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L; (-100L)] ((-100211L))
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L); (-10L); 3L] ((-20L))
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 49999L; 50000L; (-100000L); 100000L; (-50000L); 100L; 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-100000L); (-100000L)] ((-300000L))
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 [(-1L); (-8L); 2L; 4L; 4L; (-5L); 6L; (-7L); 8L; (-9L); 0L; 10L] ((-9L))
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L)] ((-1L))
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); 100L; (-100L); (-50L); 100L; 99L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L] ((-100101L))
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; 100L; 50L] ((-100L))
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 [(-8L); (-1L); 2L; (-3L); 4L; 6L; (-7L); 8L; (-9L); 10L] ((-10L))
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 [2L; (-2L); 3L; (-4L); 5L; (-6L); (-99L); 7L; (-100L); (-9L); 9L; (-10L); 7L] ((-208L))
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; 20L; (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 101L; 50L] ((-100141L))
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 2L; 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-39L); (-1L)] ((-41L))
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L)] ((-1L))
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 [1L; (-2L); 3L; 9L; (-4L); 5L; (-6L); (-8L); 9L; (-2L); (-10L)] ((-17L))
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 [1L; (-2L); 3L; (-4L); 6L; 5L; (-6L); 2L; 7L; (-8L); 9L; 4L; 1L; 2L; 70L; (-1L)] ((-8L))
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-99999L); (-100000L); (-100000L)] ((-299999L))
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 [(-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50000L); (-7L)] ((-150107L))
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 [(-10L); (-9L); 8L; (-7L); (-6L); (-5L); (-4L); (-3L); (-1L); (-1L)] ((-38L))
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 [(-1L); (-20L); (-5L); 2L; 4L; (-5L); (-7L); 8L; (-9L); 10L] ((-33L))
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 [10L; (-20L); 30L; (-40L); 50L; (-60L); 70L; (-80L); 60L; (-100L)] ((-120L))
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-100000L); (-100000L)] ((-300000L))
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-1L))
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); (-1L)] ((-2L))
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; 4L; (-8L); 9L; 4L; 1L; 6L; 2L; (-1L); (-6L)] ((-8L))
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 99L; (-100L); (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L; 50L; (-50L)] ((-100262L))
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); 1L; 0L; 1L; (-1L); 1L; (-1L); 1L; 1L] ((-101L))
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L] ((-1L))
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; 1L; 6L; 1L; (-1L); (-6L)] ((-8L))
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-7L); (-4L); (-3L); (-2L); (-1L)] ((-62L))
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 [1L; 3L; (-30L); 5L; (-6L); 7L; (-8L); 9L; 4L; 4L; 1L; 6L; 2L; (-1L); (-6L)] ((-32L))
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 [(-100L); 50L; 8L; (-50L); 50L; (-50L); 100L; (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-51L); 100L] ((-151L))
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 [70L; (-2L); (-4L); 5L; (-100000L); 8L; (-8L); 9L; 4L; 2L; (-1L)] ((-100001L))
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-3L); 2L; (-1L); 5L] ((-8L))
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-2L))
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); 1L; 2L; 1L; (-1L); 1L; (-1L); 1L] ((-101L))
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 [(-1L); (-8L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-9L); 10L; 8L] ((-13L))
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-101L); (-50L); 100L; (-100L); 49L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-51L); 100L] ((-203L))
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); 100L; (-100L); (-50L); 100L; 60L; 99L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L] ((-100101L))
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 60L] ((-2L))
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 [1L; (-2L); 3L; 5L; (-6L); 7L; (-8L); 9L; 4L; 4L; 1L; 6L; 2L; (-1L); (-6L)] ((-8L))
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; 4L; (-8L); 9L; 1L; 4L; 1L; 6L; 2L; (-1L); (-6L)] ((-8L))
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; 20L; (-50L); 100L; (-51L); (-100L); (-100000L); 50L; (-51L); 101L; 50L] ((-100192L))
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 [1L; (-2L); 3L; (-4L); 4L; 5L; (-6L); 7L; (-8L); 9L; (-10L); (-4L); 1L; 7L] ((-14L))
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); 1L; (-50L); 1L; (-1L); 1L; (-1L)] ((-150L))
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 [1L; 1L; (-2L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-40L); 1L; (-1L); 1L] ((-42L))
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 [1L; (-2L); 1L; (-1L); (-3L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-6L))
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 [1L; (-2L); 1L; (-1L); 1L; (-99L); (-1L); 1L; (-1L); 1L; 0L; 1L; (-1L)] ((-101L))
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 [(-1L); (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 4L; 4L; 1L; 6L; 2L; (-1L); (-6L); 7L] ((-8L))
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 [(-1L); (-8L); 2L; (-3L); 4L; (-5L); 6L; 49L; (-7L); 8L; (-9L); 10L] ((-11L))
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 [(-100L); 49L; (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L] ((-100251L))
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; 1L; 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L)] ((-1L))
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); 1L; (-50L); 1L; (-1L); (-3L); 1L; (-1L); (-1L)] ((-154L))
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); (-90L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-100000L)] ((-200090L))
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 20L; (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 101L; 50L] ((-100241L))
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 0L; 9L; (-10L); (-10L)] ((-20L))
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 [(-3L); (-2L); 3L; (-4L); 5L; 50L; 7L; (-8L); (-3L); (-10L)] ((-21L))
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L; 50L] ((-100211L))
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; 1L; (-1L)] ((-1L))
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 [1L; (-2L); 3L; (-4L); 4L; 5L; (-6L); 7L; (-8L); 10L; 9L; (-10L); (-4L)] ((-14L))
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 [1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); (-6L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-7L))
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; 1L; 6L; 1L; (-6L)] ((-8L))
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L; (-100L); 100L] ((-100211L))
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 [(-100L); (-10L); (-51L); 100L; 50L; (-50L); (-100L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L; (-100L); 100L] ((-100212L))
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 [1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; 1L] ((-2L))
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-50000L); (-8L); 9L; 10L; 4L; 1L; 2L; 70L; (-1L)] ((-50008L))
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50001L; 100000L; (-50000L); 50000L; 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-100000L); (-100000L)] ((-300000L))
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-3L); 2L; (-1L); 5L; (-3L)] ((-8L))
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); 100L; (-100L); (-50L); 100L; 99L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L; (-100L)] ((-100101L))
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 [1L; (-2L); 3L; (-5L); 5L; (-6L); 7L; 5L; (-8L); 9L; 4L; 2L; 2L; 70L; (-1L); 5L] ((-8L))
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 [1L; (-2L); 3L; (-4L); 4L; 5L; (-6L); 7L; 49L; 10L; 9L; (-10L); (-4L); (-6L)] ((-20L))
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 10L; 4L; 1L; 2L; 70L; (-1L); 9L] ((-8L))
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 [(-100L); (-50000L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L; 50L] ((-150211L))
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 [(-100L); 50L; 99L; (-50L); 100L; (-100L); (-100000L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-51L); (-7L)] ((-100158L))
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-50L); 100L; 100L] ((-150L))
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-90L); (-6L); 9L; 4L; 1L; 6L; 2L; (-7L); (-1L); (-6L)] ((-96L))
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 [2L; (-2L); 1L; (-1L); 1L; (-99L); (-1L); 1L; 1L; 0L; 1L; (-1L)] ((-101L))
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); 2L; (-50L); 1L; (-1L); (-3L); 1L; (-1L); (-1L)] ((-153L))
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 [1L; (-2L); (-3L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L); (-10L); (-8L)] ((-28L))
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 [1L; (-1L); 1L; (-1L); (-1L); (-2L); 1L; (-1L); 1L; (-9L); (-1L); 1L; (-1L)] ((-13L))
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 [(-3L); (-2L); 3L; (-4L); 5L; 50L; 7L; (-8L); (-50000L); (-10L); 50L; 7L] ((-50018L))
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 [1L; 0L; 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-3L); 2L; (-1L); 5L; (-3L)] ((-8L))
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 [1L; (-2L); 3L; (-4L); 5L; (-7L); 7L; (-8L); 9L; (-3L); 2L; (-1L); (-4L)] ((-8L))
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); 1L; (-50L); 1L; (-1L); 0L; (-3L); 1L; (-1L); (-1L)] ((-154L))
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 [1L; 1L; (-2L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); (-40L); 1L; (-1L); 1L] ((-43L))
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 49999L; 50000L; (-100000L); 100000L; (-50000L); 100L; 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-100000L); (-100000L); (-100000L)] ((-400000L))
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 [1L; 99L; 1L; (-1L); (-1L); 1L; (-1L); 1L; (-9L); (-1L); 1L; (-1L)] ((-11L))
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-50000L); (-8L); 9L; 10L; 4L; 1L; 2L; 70L; (-1L); 7L] ((-50008L))
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); 1L; (-50L); 1L; (-1L); 1L; (-1L); 1L] ((-150L))
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 [(-10L); (-9L); 8L; (-7L); (-6L); (-5L); (-4L); (-3L); (-1L); (-6L); (-1L)] ((-44L))
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 [10L; (-20L); 30L; (-40L); 50L; 1L; 70L; (-80L); 60L; 90L; (-100L); 10L] ((-100L))
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 [3L; (-2L); 3L; (-4L); 5L; (-6L); (-8L); (-1L); 9L; (-2L); 4L; (-10L)] ((-15L))
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); 100L; (-100L); 100L; 99L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L; (-100L)] ((-100101L))
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); 1L; 1L; (-1L); (-3L); 1L; (-1L); (-1L)] ((-104L))
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 [(-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-1L))
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 [(-39L); 10L; (-20L); 30L; (-40L); 50L; (-80L); 4L; 90L; (-100L)] ((-100L))
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-99L); 50L; (-50L); 100L; (-100L); 50L; 100L; (-100L); 9L; (-50L); 50001L; 100L; 50L] ((-141L))
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 [(-1L); (-8L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-1L); (-9L); 10L; 8L] ((-14L))
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 [10L; (-20L); 30L; (-40L); 50L; 69L; (-80L); 60L; (-100L); 90L; (-100L); 60L] ((-130L))
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 [100L; (-10L); (-50L); 100L; 50L; (-50L); (-100L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L; (-100L); 100L] ((-100201L))
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); (-50L); 100L; (-100L); (-100000L); 50L; 30L; (-51L); 100L; 50L; (-50L)] ((-100260L))
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L); (-10L); 5L] ((-20L))
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 [(-100L); (-10L); (-99999L); 100L; 50L; (-50L); (-100L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L; (-100L)] ((-200160L))
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 [1L; (-2L); 3L; (-4L); (-1L); 5L; (-6L); 7L; (-8L); 9L; (-10L); (-10L)] ((-20L))
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 [1L; (-2L); (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; 1L; 2L; 70L; (-1L)] ((-8L))
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 2L; (-1L); 1L; 1L] ((-1L))
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); 100L; (-100L); (-50L); (-99L); 100L; 60L; 99L; 50L; (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L] ((-100101L))
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 [100000L; (-50000L); 50000L; (-100000L); (-9L); (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-100000L)] ((-300009L))
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 [1L; (-2L); 3L; (-4L); 6L; 5L; (-6L); 2L; 7L; (-8L); 9L; 4L; (-10L); 2L; 70L; (-1L)] ((-10L))
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 [1L; 0L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); 1L; (-50L); 1L; (-1L); 1L; (-1L); 1L] ((-150L))
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 [1L; (-2L); 3L; (-4L); 4L; 5L; 2L; 7L; 49L; 10L; 9L; (-10L); (-4L); (-6L)] ((-20L))
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 [(-100L); 50L; 99L; (-50L); (-99L); 100L; (-100L); (-100000L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-51L); (-7L)] ((-100207L))
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); 49L; (-100L); (-50L); 100L; (-100L); 50L; 100L; (-100L); (-100000L); (-51L); 100L] ((-100162L))
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 [(-3L); (-2L); 3L; (-4L); 5L; 50L; 7L; (-8L); (-50000L); (-10L); 7L] ((-50018L))
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-52L); 100L; 50L] ((-100262L))
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 [1L; (-2L); 3L; 6L; 5L; (-6L); 7L; (-8L); 9L; (-3L); 2L; (-1L); 5L] ((-8L))
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L)] ((-1L))
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 [(-100L); (-10L); 100L; 50L; (-50L); (-100L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L; (-100L)] ((-100201L))
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 [1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); (-6L); 1L; 40L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 30L; (-1L); (-51L); (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-53L))
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 [(-10L); 1L; (-2L); 3L; (-4L); 5L; (-6L); 6L; (-8L); (-1L); 9L; (-10L); (-10L); (-10L)] ((-37L))
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 [1L; (-2L); 3L; 9L; (-4L); 5L; (-6L); 9L; (-2L); (-10L)] ((-12L))
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 [1L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-2L))
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 [(-100L); (-39L); 50L; 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L] ((-139L))
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); (-50L); 100L; (-100L); 99L; 50L; (-51L); 100L; (-50L)] ((-260L))
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 [1L; (-2L); 3L; 5L; (-6L); 7L; (-8L); 9L; 4L; 4L; 6L; 2L; (-1L); (-6L)] ((-8L))
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 9L; (-50L); 100L; 50L; 100L; 50L] ((-141L))
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 [1L; (-2L); 3L; (-4L); (-1L); 5L; (-6L); 7L; (-8L); 9L; (-10L); (-10L); (-10L)] ((-30L))
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 [1L; (-2L); 3L; (-4L); 5L; (-6L); (-99L); 7L; (-100L); (-9L); 9L; (-10L)] ((-208L))
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 [(-3L); (-2L); 3L; (-4L); 4L; 50L; 7L; (-8L); (-3L); (-10L)] ((-21L))
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); 50L; 100L; (-100L); (-100000L); (-51L); 100L] ((-100211L))
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; (-3L); 2L; (-1L); (-1L)] ((-8L))
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 [1L; (-2L); 3L; 9L; (-4L); 5L; 9L; (-2L); (-10L)] ((-12L))
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 [10L; (-20L); 30L; (-40L); 50L; 69L; (-80L); 60L; (-100L); (-100L); 60L] ((-220L))
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 [(-1L); (-8L); 2L; 30L; 4L; 4L; (-5L); 6L; (-7L); 8L; (-1L); (-9L); 10L] ((-10L))
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 [(-1L); (-8L); 2L; 4L; 4L; (-5L); 6L; (-7L); 8L; (-9L); 10L; 4L] ((-9L))
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L)] ((-3L))
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); 1L; 2L; 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L)] ((-101L))
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 [50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-99L); 50L; (-50L); 100L; (-100L); 50L; 100L; (-100L); 9L; (-50L); 50001L; 100L; 50L] ((-141L))
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 [3L; (-2L); 3L; (-4L); 5L; (-6L); (-8L); (-2L); 9L; (-2L); 4L; (-10L); 9L] ((-16L))
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 [1L; (-2L); (-8L); 1L; (-1L); (-3L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-14L))
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 [(-1L); 1L; (-1L); 1L; 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 [(-1L); (-8L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-9L); 10L; (-1L)] ((-13L))
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 [1L; (-2L); 3L; (-4L); 5L; (-7L); 7L; (-8L); 9L; (-3L); 2L; (-1L); 6L; (-4L)] ((-8L))
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 [(-1L); (-8L); 2L; (-7L); (-3L); 4L; (-5L); 6L; 5L; (-4L); (-7L); (-8L); 8L; (-9L); 10L] ((-27L))
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 [(-39L); 10L; (-20L); 30L; (-40L); 50L; (-60L); 4L; 90L; (-100L)] ((-100L))
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50001L; 100000L; (-50000L); 50000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-100000L); (-100000L)] ((-300000L))
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 [0L; (-2L); 3L; (-4L); 4L; 5L; (-6L); 7L; 49L; 10L; 9L; (-10L); (-4L); (-6L)] ((-20L))
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 [(-1L); (-8L); (-9L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-9L); 10L] ((-22L))
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L); (-10L); (-10L); (-4L); 7L] ((-34L))
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 [1L; 99L; 1L; (-1L); 1L; (-1L); 1L; (-7L); (-9L); (-1L); 1L; (-1L)] ((-17L))
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 [1L; (-2L); 1L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L)] ((-3L))
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 [0L; (-2L); 3L; (-4L); 4L; 5L; (-6L); 7L; 49L; 10L; 9L; (-10L); (-4L); (-6L); 4L] ((-20L))
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 [1L; (-2L); (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L); 7L; (-2L); 7L; 7L] ((-10L))
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 [(-1L); (-8L); 2L; (-3L); 4L; (-5L); 6L; 5L; (-4L); (-7L); (-8L); 8L; 10L; 8L] ((-19L))
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); 100L; (-100L); (-50L); 101L; 99L; (-100L); 100L; 50L; (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L; (-100L); (-50L)] ((-100151L))
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 [1L; 50001L; (-2L); 3L; (-4L); 5L; (-6L); (-99L); 7L; (-100L); (-9L); 9L; (-10L)] ((-208L))
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 [(-1L); (-2L); (-4L); 5L; (-6L); 7L; 1L; 4L; 4L; 1L; 6L; 2L; (-1L); (-6L); 7L] ((-8L))
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 [1L; (-2L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 20L; 1L; (-1L)] ((-2L))
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 [1L; (-1L); 1L; (-1L); 1L; (-20L); (-1L); 1L; (-100L); (-1L); 1L; 0L; 1L; (-1L); 1L; (-1L)] ((-121L))
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 [1L; (-2L); (-3L); 3L; 0L; (-7L); (-4L); 5L; (-6L); 7L; (-8L); 10L; (-10L); (-10L); (-8L)] ((-33L))
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 [1L; 50001L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L); 7L; (-2L); 7L] ((-10L))
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-90L); (-6L); 2L; 9L; 4L; 1L; 6L; 2L; (-7L); (-1L); (-6L)] ((-96L))
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 [1L; (-2L); 3L; (-4L); (-6L); 7L; (-50000L); (-8L); 9L; 10L; 4L; 1L; 2L; 70L; (-1L); 7L] ((-50011L))
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 [(-10L); (-9L); 8L; (-7L); (-6L); (-5L); (-4L); (-3L); (-1L); (-6L); (-1L); (-9L)] ((-53L))
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 [1L; (-2L); (-8L); 0L; 1L; (-1L); (-3L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 2L; 1L] ((-14L))
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 [1L; (-1L); 1L; 1L; (-1L); 1L; (-100L); (-1L); 1L; (-50L); 1L; (-1L); (-3L); 1L; (-1L); (-1L)] ((-154L))
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 [(-100L); (-39L); 50L; 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-50L)] ((-139L))
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 [0L; (-2L); 3L; (-4L); 4L; 5L; (-6L); 7L; 99L; 10L; 9L; (-10L); (-4L); (-6L); 4L] ((-20L))
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 [1L; (-2L); (-3L); 3L; 0L; (-7L); (-4L); 5L; (-6L); 6L; (-8L); 10L; (-10L); (-10L); (-8L)] ((-34L))
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 [1L; (-1L); 1L; (-1L); 1L; (-1L); (-20L); (-100L); (-1L); 1L; (-50L); 1L; (-1L); 1L; (-1L); 1L] ((-171L))
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); (-50L); 100L; (-100L); (-100000L); 50L; 30L; (-51L); 100L; 50L; (-50L); (-100L)] ((-100260L))
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 [1L; 1L; (-2L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); (-40L); 1L; 1L; 1L] ((-43L))
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 [1L; (-2L); 3L; (-4L); 5L; (-6L); (-3L); (-8L); 9L; (-10L); (-10L); (-8L); (-8L)] ((-44L))
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 [1L; (-1L); 1L; (-1L); 1L; 9L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-8L); 1L; 1L] ((-9L))
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 [1L; (-1L); 1L; (-1L); (-99L); 0L; 1L; (-1L); 1L; (-1L); (-6L); 1L; (-2L); 1L; (-1L); 1L; 1L; (-80L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-185L))
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 [100000L; (-50000L); 50000L; (-100001L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-100000L); (-100000L)] ((-300000L))
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 [10L; (-20L); 30L; (-40L); 50L; 1L; 70L; (-80L); 60L; 90L; (-100L); 10L; (-20L)] ((-110L))
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 [100L; (-10L); (-50L); 100L; 50L; (-50L); (-100L); 100L; (-100L); 49L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L; (-100L); 100L] ((-100202L))
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-50L)] ((-100L))
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 [0L; (-2L); 3L; (-4L); 4L; 5L; (-6L); 7L; 49L; 10L; 9L; (-10L); (-4L); (-6L); 10L] ((-20L))
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); (-50L); 1L; (-1L); 1L; (-1L); 1L] ((-151L))
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 [1L; (-2L); 3L; (-4L); 4L; 5L; (-6L); 7L; (-8L); 9L; (-10L); (-4L); 3L] ((-14L))
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); (-50L); 100L; (-40L); (-100000L); 50L; 30L; (-51L); 100L; 50L; (-50L); (-100L); (-50L)] ((-100221L))
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 [1L; (-2L); 3L; (-4L); (-6L); 7L; (-50000L); (-8L); 9L; 10L; 70L; 4L; 1L; 2L; 70L; (-1L); 7L] ((-50011L))
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 99L; (-100L); (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L; 50L; (-50L); (-50L)] ((-100262L))
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 [(-1L); 1L; (-1L); 1L; 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L] ((-1L))
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 [1L; (-2L); 3L; (-4L); (-6L); 7L; (-8L); 9L; 4L; 4L; 1L; 6L; 5L; 2L; (-1L); (-6L)] ((-11L))
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 [1L; (-2L); 3L; 5L; (-6L); 7L; 9L; 4L; 4L; 6L; 2L; (-1L); (-6L)] ((-7L))
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 [(-3L); (-2L); 3L; (-4L); 4L; 50L; 7L; (-8L); 50L; (-3L); (-10L)] ((-13L))
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 [(-3L); (-2L); 3L; (-4L); (-4L); 5L; 50L; 7L; (-8L); (-50000L); (-10L); 7L] ((-50018L))
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-90L); (-7L); (-6L); 9L; 4L; 1L; 6L; 2L; (-7L); (-1L); (-6L); (-6L)] ((-103L))
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); (-1L)] ((-2L))
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 [3L; (-2L); 3L; (-4L); 5L; (-6L); (-8L); (-1L); (-2L); 4L] ((-17L))
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 [10L; (-20L); 30L; (-40L); 50L; 1L; 70L; (-80L); 60L; 90L; (-100L); 10L; (-20L); 70L] ((-110L))
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 [1L; (-1L); 1L; (-1L); (-1L); (-2L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-4L))
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 [(-3L); (-2L); (-4L); 4L; 50L; 7L; (-8L); 50L; (-3L); (-10L); (-99999L)] ((-100012L))
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 [1L; (-2L); 3L; (-9L); (-4L); (-1L); 5L; (-6L); 7L; (-8L); 9L; (-10L); (-10L); (-10L)] ((-37L))
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 [(-100L); 50L; (-50L); 100L; (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-51L); 100L; 100L; (-100L)] ((-151L))
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 [1L; (-2L); 3L; (-5L); 5L; (-6L); 7L; 5L; (-8L); 9L; 4L; 2L; 70L; (-1L); 5L; (-2L)] ((-8L))
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); 100L; (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100000L; 100L; (-100L); (-100000L); 50L; (-51L); 100L] ((-100101L))
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); 100L; (-100L); 100L; 99L; (-100L); 50L; (-50L); 100L; 9L; (-100L); (-100000L); 50L; (-51L); 100L; (-100L)] ((-100101L))
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 [1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); (-6L); 1L; 40L; 1L; (-1L); 1L; 1L; (-1L); 30L; (-1L); (-51L); (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-53L))
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 [1L; (-2L); 3L; (-5L); 5L; (-6L); 7L; 5L; 9L; 4L; 2L; 2L; 70L; (-1L); 5L] ((-6L))
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 [(-8L); (-1L); 2L; (-3L); 4L; 6L; (-7L); 8L; (-9L)] ((-10L))
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 [(-100L); 50L; 20L; 99L; (-50L); (-99L); 100L; (-100L); (-100000L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-51L); (-7L); (-100L)] ((-100307L))
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; 0L; (-1L); 0L; 1L; (-1L); 1L; 1L; 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 2L; 1L; (-1L)] ((-1L))
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-90L); (-6L); 2L; 9L; 4L; 1L; 6L; 2L; (-7L); (-1L); (-6L); 6L] ((-96L))
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 [1L; (-2L); 3L; 9L; 101L; 5L; (-6L); 9L; (-2L); (-10L)] ((-12L))
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 [1L; 1L; (-1L); 1L; (-99L); (-1L); 1L; (-1L); 1L; 0L; 1L; (-1L)] ((-100L))
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 [10L; (-20L); (-40L); 50L; (-60L); 70L; (-80L); 60L; 90L; (-100L)] ((-100L))
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 [(-10L); (-50L); 100L; 50L; (-50L); (-100L); 100L; (-100L); 49L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L; (-100L); 100L] ((-100202L))
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 [1L; (-2L); 3L; (-4L); 4L; (-6L); 7L; 49L; 10L; 9L; (-10L); (-4L); (-6L)] ((-20L))
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-1L); (-1L)] ((-54L))
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-51L); 100L; 50L; 100L] ((-101L))
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 [1L; (-1L); 1L; (-1L); 1L; 9L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L] ((-1L))
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 [100000L; (-50000L); 50000L; (-100000L); (-9L); (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-100000L)] ((-200009L))
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 [(-100L); (-10L); (-99999L); 100L; 50L; (-50L); (-100L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); (-100L)] ((-200260L))
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 [(-10L); (-50L); 100L; 50L; (-50L); (-100L); 101L; 100L; (-100L); 49L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L; (-100L); 100L] ((-100152L))
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 [(-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 49999L; 50000L; (-100000L); 100000L; (-50000L); 100L; 50000L; (-100000L); (-50000L); 50000L; (-100000L); (-100000L); (-100000L); (-100000L)] ((-500000L))
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 [1L; (-2L); 3L; (-4L); 5L; (-6L); (-99L); 7L; (-100L); 9L; (-10L); 7L] ((-199L))
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 [(-1L); 1L; (-2L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-2L))
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 [100L; (-50L); 50L; (-50L); (-100L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L; (-100L); 100L] ((-100201L))
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 [0L; (-2L); 3L; (-4L); 4L; (-5L); 5L; (-6L); 7L; 49L; 99L; 9L; (-10L); (-4L); (-6L); 4L] ((-20L))
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 [(-20L); 30L; (-40L); 50L; 1L; 70L; (-80L); 50L; 90L; 10L; (-20L)] ((-80L))
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 30L; (-1L); 1L; (-1L); (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-2L))
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-39L); 1L; 1L; (-1L); 1L; (-1L); 1L] ((-39L))
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 [10L; (-20L); 30L; (-40L); 50L; 1L; 101L; 70L; (-80L); 3L; 90L; (-100L); 50L] ((-100L))
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 [1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; 1L; (-1L)] ((-2L))
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 [50L; (-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L; 50L] ((-100261L))
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 [(-100L); (-39L); 50L; 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; 100L] ((-139L))
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 [(-3L); (-2L); 3L; (-4L); 60L; 5L; 50L; 7L; (-8L); (-3L); (-10L); (-8L)] ((-29L))
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 [1L; (-1L); 1L; (-1L); (-99L); 0L; 1L; 1L; (-1L); (-6L); 1L; (-2L); 1L; (-1L); 1L; 1L; (-80L); 30L; 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-184L))
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 [1L; 1L; 1L; 0L; 1L; 1L] (0L)
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 [1L; (-2L); 3L; (-30L); 5L; (-6L); (-8L); 9L; 4L; 4L; 1L; 6L; 2L; (-1L); (-6L)] ((-39L))
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 [1L; (-2L); 3L; 5L; (-6L); 7L; 9L; 4L; 4L; (-7L); 6L; 2L; (-1L); (-6L)] ((-7L))
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 [1L; (-2L); 3L; (-6L); 7L; (-8L); 9L; 4L; 4L; 1L; 6L; 7L; 2L; (-1L); (-6L)] ((-8L))
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 [99L; 1L; (-1L); (-1L); 1L; (-1L); 1L; (-9L); (-1L); (-1L)] ((-12L))
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 [1L; (-2L); 3L; (-5L); 5L; (-6L); 7L; (-8L); 9L; 4L; 2L; 2L; 70L; (-1L); 5L; (-5L)] ((-8L))
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 [1L; (-2L); 3L; (-9L); (-4L); (-1L); 5L; (-6L); 7L; (-8L); 9L; (-10L); 20L; (-10L); 2L; (-10L)] ((-18L))
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 99999L; 100000L; (-50000L); (-90L); (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-100000L)] ((-250090L))
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L; 50L; 100L] ((-100161L))
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 [(-100L); 50L; (-50L); 100L; 50L; (-99999L); (-50L); 100L; (-100L); (-50L); 100L; (-2L); (-100L); 50L; (-50L); 70L; (-100L); 50L; 100L; (-100L)] ((-100131L))
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 [1L; (-1L); (-1L); 1L; 1L; (-1L); 1L; 1L; (-1L); 1L; 1L] ((-2L))
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-1L); (-9L)] ((-62L))
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; 50L; (-50L); 100L; (-100L); (-50L); 100L; 100L] ((-150L))
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 [1L; (-2L); 3L; (-4L); 5L; (-6L); (-90L); (-6L); 9L; 4L; 1L; 6L; 2L; (-7L); (-1L); (-6L)] ((-102L))
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); 100L; (-50L); 100L; (-100L); 50L; (-50L); 100000L; 100L; (-100L); (-100000L); 50L; (-51L); 100L] ((-100101L))
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 [1L; (-2L); (-4L); 5L; (-6L); (-8L); 9L; (-10L); (-10L); 5L] ((-26L))
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 [10L; (-20L); 30L; (-40L); 50L; 1L; 70L; (-80L); 60L; 90L; (-100L); 10L; (-20L); 70L; 70L] ((-110L))
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 [100000L; (-2L); 3L; 7L; 5L; (-6L); 8L; 90L; (-8L); 9L; 4L; (-3L); 2L; (-1L); 9L] ((-8L))
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); 1L; (-50L); 1L; (-1L); 50001L; (-1L)] ((-150L))
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 [1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); (-6L); 1L; 40L; 1L; (-1L); 1L; 1L; (-1L); 30L; (-1L); (-51L); (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L)] ((-53L))
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 [(-100L); 50L; (-50L); 101L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-51L); 80L; 100L] ((-101L))
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 [(-100L); 50L; (-50L); 100L; 50L; (-50L); 100L; (-100L); (-50L); 100L; (-3L); (-100L); 50L; (-50L); 70L; (-100L); 50L; (-51L); 100L; (-100L); (-100L)] ((-284L))
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 [1L; (-1L); 1L; (-1L); (-1L); (-2L); 1L; (-1L); 1L; (-9L); (-1L); 1L; (-1L); (-2L)] ((-15L))
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); (-39L); 1L; (-1L); 1L; (-1L); 1L] ((-40L))
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 [(-39L); 10L; (-20L); 30L; 50L; (-60L); (-3L); 90L; (-100L)] ((-100L))
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); (-100L); 50L; 100L; (-100L); (-100000L); (-51L); 100L] ((-100311L))
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; 30L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; 1L; (-1L)] ((-1L))
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 [1L; 50001L; (-2L); 3L; (-4L); 5L; (-6L); (-99L); 7L; (-100L); (-9L); 9L; (-10L); 50001L] ((-208L))
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-90L); (-6L); 2L; 9L; 4L; 1L; 6L; 2L; (-101L); (-1L); (-6L)] ((-180L))
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 [1L; (-2L); 3L; (-4L); 5L; 9L; (-2L); (-10L)] ((-12L))
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 [10L; (-20L); 30L; (-40L); 50L; 70L; (-7L); 60L; 90L; (-100L); 10L] ((-100L))
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 [(-1L); 2L; (-3L); 4L; (-6L); 6L; (-7L); 8L; (-9L); 10L] ((-9L))
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); 1L; (-50L); 1L; (-1L); 0L; 50001L; (-1L)] ((-150L))
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 [(-3L); (-2L); 3L; (-4L); 5L; 50L; 7L; (-8L); (-10L); 7L] ((-18L))
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 [(-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-50L); 101L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-51L); (-7L)] ((-100157L))
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 [1L; (-2L); 3L; (-4L); 5L; (-7L); 7L; (-8L); 9L; (-3L); 2L; (-1L); 6L; (-4L); 1L] ((-8L))
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L; 100L] ((-100211L))
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 [(-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); (-1L)] ((-3L))
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 [1L; 99L; 1L; (-1L); 100L; (-1L); 1L; (-7L); (-9L); (-1L); 1L; (-1L)] ((-17L))
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 [(-80L); 1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-50000L); (-8L); 9L; 10L; 4L; 1L; 2L; 70L; (-99999L); 7L] ((-149987L))
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 [100000L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; (-3L); (-1L); 4L] ((-8L))
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 [(-1L); (-8L); 2L; 4L; (-5L); 6L; 5L; (-4L); (-7L); 8L; 10L; 8L] ((-11L))
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 [(-3L); (-2L); 3L; (-4L); 5L; 50L; 7L; (-8L); (-50000L); (-4L); (-10L); 7L; (-3L)] ((-50022L))
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 [(-100L); 9L; (-50L); 100L; 50L; (-50L); (-100L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L; (-100L); (-50L)] ((-100251L))
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 [1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-39L); (-2L); 1L; 1L; (-1L); 1L; (-1L); 1L] ((-41L))
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 [10L; (-20L); 30L; (-40L); 1L; 70L; (-80L); 60L; 90L; (-100L)] ((-100L))
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 [(-30L); (-100L); (-39L); 50L; 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; 100L] ((-169L))
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); (-1L)] ((-2L))
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 [3L; (-4L); 5L; (-6L); 7L; (-8L); 0L; 9L; (-10L); (-10L)] ((-20L))
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 [10L; (-20L); 30L; (-40L); 11L; 50L; (-60L); 70L; (-80L); 90L; (-100L)] ((-100L))
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 [99L; (-1L); (-39L); 50L; 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; 100L; (-100L)] ((-100L))
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 2L; 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); (-39L)] ((-40L))
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; 30L; (-1L); 1L; 1L; (-1L); 1L; (-1L); (-60L); 1L; (-1L); 1L; 1L; (-1L); 1L; 1L; (-1L)] ((-61L))
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 [(-1L); (-8L); 2L; 4L; 4L; (-5L); 6L; (-7L); 8L; 8L; (-9L); 0L; 10L] ((-9L))
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-50L); 100L; 100L] ((-150L))
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 [(-1L); (-2L); (-4L); 5L; (-6L); 7L; 1L; (-100L); 4L; 4L; 1L; 6L; 2L; (-1L); (-6L); 7L] ((-100L))
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 [1L; (-2L); 3L; (-4L); 4L; (-6L); 7L; 49L; 10L; 9L; (-10L); (-4L); (-6L); 49L] ((-20L))
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 [1L; (-2L); (-2L); 3L; 5L; (-6L); 7L; (-8L); 9L; (-10L); 7L; (-2L); 7L; 7L] ((-10L))
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; 1L; 6L; 1L; (-7L); (-6L)] ((-13L))
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 [0L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); 2L; (-50L); 1L; (-1L); (-3L); (-1L); (-50L)] ((-203L))
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 [(-3L); (-2L); 3L; (-4L); 4L; 50L; 7L; (-8L); 7L; (-10L)] ((-11L))
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 [10L; (-20L); 30L; (-40L); 50L; 1L; (-80L); 60L; 90L; (-100L); 10L; (-20L); 70L; 70L] ((-110L))
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-50L); (-1L); 1L; (-50L); 1L; (-1L); 0L; 1L; (-1L); (-1L)] ((-101L))
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 [(-20L); 30L; (-40L); 50L; 1L; 70L; (-80L); 50L; 90L; 10L; 3L; (-20L)] ((-80L))
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 [1L; (-2L); 1L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); (-2L)] ((-5L))
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 60L; 1L] ((-3L))
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 [(-100L); 50L; (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-50L); 100L; 100L] ((-250L))
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 [3L; (-2L); 3L; (-4L); 5L; (-6L); (-8L); (-1L); (-2L); 4L; 4L] ((-17L))
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 [61L; 10L; (-20L); 30L; (-40L); 50L; 70L; (-7L); 60L; 90L; (-100L); 10L] ((-100L))
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 [1L; 69L; 3L; (-4L); 6L; 5L; (-6L); 2L; 7L; (-8L); 9L; 4L; 1L; 2L; 70L; (-50000L)] ((-50000L))
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 [(-10L); (-9L); (-8L); (-9L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L)] ((-64L))
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 [100L; (-10L); (-50L); 100L; 50L; (-50L); (-100L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L; (-100L); 100L; (-51L)] ((-100201L))
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-2L))
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 [1L; (-2L); 1L; (-1L); (-1L); 1L; (-1L); (-99999L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-100002L))
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 [(-1L); (-8L); 2L; (-3L); 4L; (-5L); 6L; 5L; (-4L); (-7L); 69L; (-8L); 8L; (-9L); 10L; 10L] ((-11L))
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 [1L; (-2L); 3L; (-4L); 6L; 5L; (-6L); 7L; (-8L); 9L; 4L; 1L; 2L; 70L; (-1L); (-1L)] ((-8L))
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 [10L; (-20L); 30L; (-40L); 50L; 69L; (-80L); 60L; (-100L); (-100L); 60L; (-100L)] ((-260L))
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 [(-39L); (-2L); 3L; (-4L); 5L; (-6L); 7L; (-90L); (-6L); 9L; 4L; 1L; 6L; 2L; (-1L); (-6L)] ((-132L))
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 [1L; (-1L); (-1L); (-1L); 1L; (-1L); 1L; (-9L); (-1L); 1L; (-1L)] ((-12L))
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 [(-10L); (-50L); 100L; 50L; (-50L); (-100L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L; (-100L)] ((-100151L))
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 0L; 9L; (-10L); (-10L); (-6L)] ((-26L))
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L)] ((-2L))
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 49999L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L)] ((-1L))
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); 100L; (-100L); 100L; 99L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L; (-100L); 100L] ((-100101L))
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 [(-100L); 50L; 99L; (-50L); (-99L); 100L; (-100L); (-100000L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-51L); (-7L); (-100L); (-50L); (-7L)] ((-100364L))
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L); (-10L); 5L; (-2L)] ((-20L))
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 [(-101L); (-10L); 100L; 50L; (-50L); 49L; (-100L); (-50L); 100L; (-100L); 50L; 100L; (-100L); (-100000L); (-51L); 100L; 100L; 100L] ((-100152L))
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 [1L; (-2L); 3L; (-4L); 5L; (-6L); (-99L); (-100L); 9L; 7L] ((-205L))
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-2L); 1L; (-1L); 1L; 1L; 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L)] ((-2L))
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 [99999L; 3L; (-2L); 3L; (-4L); 5L; (-6L); (-8L); 9L; (-2L); (-10L)] ((-17L))
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 [(-1L); 2L; (-3L); 4L; 4L; (-6L); 6L; (-7L); 8L; (-9L); 10L] ((-9L))
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 [(-10L); (-50L); 100L; 50L; (-50L); (-100L); 100L; (-100L); 7L; 50L; (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L; (-100L)] ((-100144L))
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 [(-1L); (-8L); 2L; (-3L); 4L; 6L; 5L; (-4L); (-7L); 69L; (-8L); 8L; (-9L); 10L; 10L; 10L] ((-11L))
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 [99L; 1L; (-1L); (-1L); 1L; (-1L); 0L; (-9L); (-1L); (-1L)] ((-13L))
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 2L; 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-39L); (-1L)] ((-42L))
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 [1L; (-2L); 3L; (-4L); 4L; 5L; (-6L); 7L; (-8L); 9L; (-10L); (-4L); 1L; (-4L); 7L] ((-17L))
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 [1L; (-1L); 1L; (-1L); 0L; (-90L); 1L; (-1L); 1L; (-1L); (-6L); 1L; 40L; 1L; (-1L); 1L; 1L; (-1L); 30L; (-1L); (-60L); (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); (-1L)] ((-97L))
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 [(-100L); 50L; 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-50L); 100L; 100L] ((-150L))
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); 100000L; 1L; (-1L); 1L; 0L; 30L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-2L))
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 [1L; (-2L); 3L; (-4L); (-6L); 7L; (-8L); 9L; 4L; 49999L; 1L; 6L; 5L; 2L; (-1L); (-6L)] ((-11L))
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 [40L; (-2L); 3L; (-5L); 5L; (-6L); 7L; 5L; (-8L); 9L; 4L; 2L; 70L; (-1L); 5L; (-2L)] ((-8L))
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 [(-1L); (-8L); 2L; (-3L); 4L; (-5L); (-7L); 8L; (-8L); 10L] ((-18L))
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 [1L; (-2L); 3L; 50001L; 4L; 5L; (-6L); 7L; (-8L); 9L; (-10L); (-4L); 1L; 7L] ((-14L))
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 [(-100L); (-39L); 50L; 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; 100L; 100L] ((-139L))
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 [1L; (-1L); 1L; (-1L); 1L; (-1L); (-20L); (-100L); (-1L); 1L; (-50L); 1L; (-1L); 1L; (-1L); 0L; 1L] ((-171L))
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 9L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L)] ((-3L))
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-100000L); 50000L] ((-250000L))
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 [(-1L); (-8L); 2L; 4L; 4L; (-5L); 6L; (-7L); 8L; (-9L); 9L; 4L] ((-9L))
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 [10L; (-20L); 30L; (-40L); 50L; (-60L); 70L; 11L; (-80L); 60L; 90L; (-100L)] ((-100L))
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 [1L; (-2L); (-51L); (-9L); (-4L); (-1L); 5L; (-6L); 7L; (-8L); 9L; (-10L); 20L; (-10L); 2L; (-10L)] ((-70L))
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-1L))
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); (-40L); 1L; (-1L); 1L; (-1L); 1L] ((-41L))
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 [2L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L); (-10L); (-8L)] ((-28L))
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 [(-8L); (-1L); 2L; (-3L); 4L; (-5L); 3L; 6L; 8L; (-9L); 10L] ((-11L))
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 [1L; (-1L); 0L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L)] ((-2L))
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 [(-1L); (-2L); (-4L); 5L; (-6L); 7L; 1L; 4L; 4L; 1L; 6L; 2L; (-1L); (-6L); 7L; 5L] ((-8L))
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); 60L; 1L; 1L; (-1L); 1L; (-1L)] ((-101L))
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 [(-99L); (-10L); (-50L); 100L; 50L; (-50L); 100L; (-100L); (-50L); 100L; 60L; 99L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L] ((-100101L))
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 [0L; (-2L); 3L; (-4L); 4L; 5L; (-6L); 7L; 49L; 10L; 9L; (-10L); (-4L); (-6L); 9L] ((-20L))
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 [1L; (-2L); 1L; (-1L); (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L)] ((-4L))
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 [1L; (-2L); (-3L); 3L; (-4L); 5L; (-4L); (-6L); 7L; (-8L); 9L; (-10L); (-10L); (-8L)] ((-31L))
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 [(-100L); (-50000L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-100L); 50L; 100L; (-100L); (-100000L); (-51L); 100L; 50L] ((-150261L))
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 [(-10L); 100L; 50L; (-50L); (-100L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 100L; (-100L)] ((-100201L))
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 [(-1L); (-8L); 2L; 4L; (-5L); 6L; 5L; (-4L); (-7L); 8L; 10L; 8L; (-1L)] ((-11L))
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 [2L; (-2L); 3L; 1L; 5L; (-6L); 7L; (-8L); 9L; (-10L); (-10L); (-8L)] ((-28L))
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-6L); 9L; 4L; 1L; 6L; 2L; (-1L); (-6L); 9L] ((-7L))
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 [(-1L); (-8L); 2L; 4L; (-5L); 6L; 5L; (-4L); (-7L); (-8L); 8L; 10L; 8L] ((-19L))
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; 3L; 50L; (-50L); 100L] ((-100L))
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-101L); (-50L); 100L; (-100L); 49L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-51L); 100L] ((-253L))
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 [10L; (-20L); 30L; 30L; (-39L); 50L; 1L; 70L; (-80L); 60L; 90L; (-100L); 10L] ((-100L))
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 [1L; (-2L); 3L; (-4L); 6L; 5L; (-6L); 2L; 7L; (-8L); 9L; 1L; 4L; 1L; 2L; 70L; (-1L)] ((-8L))
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); (-100L)] ((-100361L))
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 [100000L; (-50000L); 50000L; (-100000L); (-9L); (-50000L); 50000L; (-100000L); 100000L; (-50000L); (-50001L); 50000L; 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-100000L)] ((-250010L))
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 [(-100L); 50L; 3L; 100L; (-100L); 50L; (-101L); (-50L); 100L; 49L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 4L; (-51L); 100L] ((-201L))
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); (-1L); (-1L)] ((-3L))
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 [1L; (-2L); 3L; (-4L); 5L; (-5L); 7L; (-8L); 9L; (-10L); (-10L); 50000L; 5L; 3L] ((-20L))
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); 49L; (-100L); (-50L); 100L; (-100L); (-100L); (-100000L); (-51L); 100L] ((-100312L))
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 [(-100L); (-10L); (-60L); (-50L); 100L; 50L; (-50L); (-100L); (-100L); 99L; (-100L); (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L; (-50L)] ((-100372L))
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 [1L; (-2L); 3L; (-4L); 5L; (-6L); (-3L); (-8L); 9L; (-10L); (-10L); (-8L); (-8L); (-6L)] ((-50L))
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 [10L; (-20L); 30L; (-40L); 50L; (-60L); 70L; 11L; (-80L); 60L; 90L; (-100L); 90L] ((-100L))
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 [1L; (-2L); 3L; (-4L); 4L; 5L; (-6L); (-8L); 9L; (-10L); (-4L); 1L; (-4L); 7L] ((-22L))
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 [1L; 3L; (-4L); 5L; (-7L); 7L; (-8L); 9L; (-3L); 2L; (-1L); (-4L)] ((-8L))
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 [1L; 1L; (-2L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); (-60L); (-40L); 1L; (-1L); 1L] ((-103L))
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-50000L); (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); (-100L); 100L] ((-150361L))
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 [1L; (-2L); 3L; (-4L); (-1L); 5L; (-6L); 7L; (-8L); 9L; (-10L); (-10L); (-10L); (-10L)] ((-40L))
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 [100000L; (-2L); 3L; 7L; 5L; 8L; 90L; (-8L); 9L; 4L; (-3L); 2L; (-1L); 9L] ((-8L))
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 [1L; (-2L); 3L; (-4L); 6L; 5L; (-6L); 2L; 7L; (-8L); 9L; 4L; (-10L); 2L; 69L; (-1L)] ((-10L))
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 [1L; (-1L); (-1L); (-1L); 1L; (-1L); 1L; (-9L); (-1L); 1L; (-1L); (-1L)] ((-13L))
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-100L); (-1L); 0L; 1L; (-1L); 1L; (-1L)] ((-101L))
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 [1L; (-2L); 3L; (-4L); (-70L); 4L; 5L; (-6L); 7L; (-8L); 9L; (-10L); (-4L); 1L; 7L] ((-77L))
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); 100L; (-100L); (-50L); (-99L); 100L; 60L; 99L; 50L; (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L; 99L] ((-100101L))
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 [(-100L); (-10L); (-50L); 100L; (-90L); (-50L); (-100L); 100L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); (-51L); 101L; 100L; 100L] ((-100351L))
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 50L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 2L; (-1L); 1L; 1L] ((-1L))
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); 100L; (-100L); 80L; (-99L); 99L; (-100L); 50L; (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L; (-100L)] ((-100121L))
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 [(-1L); 1L; (-1L); 1L; 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 30L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L] ((-1L))
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 [(-1L); (-8L); 2L; 4L; (-5L); 6L; 5L; (-4L); (-10L); 8L; 10L; 8L; (-1L)] ((-14L))
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 [11L; 2L; (-2L); 3L; 1L; 5L; (-6L); 7L; (-8L); 9L; (-10L); (-10L); (-8L)] ((-28L))
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 [1L; (-2L); 3L; (-4L); 5L; (-7L); (-99L); (-100L); 9L; 7L] ((-206L))
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 [1L; (-2L); 3L; 100L; 5L; (-6L); 7L; (-8L); 9L; (-3L); 2L; 20L; (-1L); 5L; (-3L); (-2L)] ((-8L))
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 [(-100L); (-10L); (-50L); 50L; (-50L); 100L; (-100L); (-50L); (-99L); 100L; 60L; 99L; 50L; (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L; 99L] ((-100101L))
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; 4L; (-8L); 9L; (-10L)] ((-10L))
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-8L); (-1L); 30L; (-1L); 1L; (-1L); 50L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 2L; (-1L); 1L; 1L] ((-9L))
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 [1L; (-2L); 3L; (-5L); 5L; (-6L); 7L; 5L; (-8L); 9L; 4L; 2L; 70L; (-1L); 5L; (-2L); (-2L)] ((-8L))
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 [1L; 1L; (-2L); 1L; (-30L); (-1L); 1L; (-1L); 2L; (-1L); (-1L); 1L; 1L; 1L] ((-32L))
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 [10L; (-20L); 30L; (-40L); 50L; (-60L); (-4L); 70L; (-80L); 60L; (-100L)] ((-120L))
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 [(-100L); (-100L); (-50000L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-100L); 50L; 100L; (-100L); (-100000L); (-51L); 100L; 50L] ((-150361L))
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 [(-1L); (-8L); 2L; (-3L); 4L; (-5L); 6L; 5L; (-4L); (-4L); (-7L); (-8L); 8L; 10L; 8L] ((-23L))
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 [0L; (-1L); 1L; (-1L); 1L; 1L; (-100L); (-1L); 2L; (-50L); 1L; (-1L); (-3L); (-1L); (-50L)] ((-203L))
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 [1L; 99L; 1L; (-1L); 1L; (-1L); 1L; (-9L); (-1L); 1L; (-2L); (-1L)] ((-12L))
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 [101L; (-100L); (-10L); (-50L); 100L; 50L; 49L; (-100L); (-50L); 100L; (-100L); 50L; 100L; (-100L); (-100000L); (-51L); 100L; (-10L)] ((-100151L))
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 [49L; (-100L); 50L; (-50L); 100L; (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-51L); 100L; 100L; (-100L)] ((-151L))
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 [1L; (-1L); 50000L; (-1L); 1L; (-1L); 1L; (-9L); (-1L); 1L; (-1L); (-1L)] ((-11L))
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 [1L; 9L; (-2L); 3L; 5L; (-6L); 7L; (-8L); 9L; 4L; 4L; 6L; 2L; (-6L)] ((-8L))
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 [100000L; (-50000L); 50000L; (-100000L); (-9L); (-50000L); 50000L; (-100000L); 100000L; (-50000L); (-50001L); 50000L; 99999L; 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-100000L)] ((-200010L))
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); 100L; (-50L); 100L; (-100L); 50L; (-50L); 100000L; 100L; (-100L); (-100000L); 50L; (-51L); 100L; (-50L)] ((-100101L))
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-7L); (-4L); (-3L); (-2L); (-1L); (-1L)] ((-63L))
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 [1L; (-2L); 3L; (-5L); 5L; (-6L); 7L; (-8L); 9L; 4L; 2L; 2L; 70L; (-1L); 2L] ((-8L))
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 [(-39L); 10L; (-19L); 30L; (-40L); 50L; (-80L); 4L; 90L; (-100L)] ((-100L))
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 [(-1L); (-8L); 2L; (-3L); 4L; (-7L); 8L; (-8L); 10L] ((-13L))
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); (-50L); 100L; (-100L); (-100000L); 50L; (-51L); 100L; (-20L); 50L] ((-100261L))
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 [(-100L); (-10L); (-50L); 100L; 50L; (-50L); (-100L); (-50L); 100L; (-100L); (-50L); 100L; (-40L); (-100000L); 50L; 30L; (-51L); 100L; 50L; (-50L); (-100L); (-50L); (-50L)] ((-100271L))
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 [(-8L); (-1L); 2L; (-3L); 4L; 6L; (-7L); (-9L)] ((-16L))
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 [1L; (-2L); 3L; 9L; (-4L); 5L; (-6L); 9L; (-10L)] ((-10L))
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 [1L; (-2L); (-4L); (-9L); 5L; (-6L); 7L; (-8L); 9L; (-10L); (-10L); (-10L); (-10L)] ((-48L))
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 [(-30L); (-100L); (-39L); 50L; 100L; (-100L); 50L; (-50L); 100L; (-100L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; 100L; (-39L); 50L] ((-169L))
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 [(-1L); (-5L); 2L; 4L; (-5L); (-7L); 8L; (-9L); 10L] ((-13L))
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 [(-100L); 50L; (-50L); 100L; 50L; (-99999L); (-50L); 100L; (-100L); (-19L); (-2L); (-100L); 50L; (-50L); 70L; (-100L); 50L; 100L; (-100L); (-100L)] ((-100250L))
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 [1L; (-2L); 3L; 5L; (-6L); 7L; 9L; 4L; 4L; (-7L); (-80L); 6L; 2L; (-1L); (-6L)] ((-87L))
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 [10L; (-20L); (-40L); 50L; (-60L); 70L; (-80L); 60L; 90L; (-100L); (-40L)] ((-140L))
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 [0L] (0L)
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 [1L; (-1L); 0L] ((-1L))
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 [1L; (-1L); (-1L)] ((-2L))
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 [1L; (-1L); 1L] ((-1L))
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 [1L; (-1L); 2L] ((-1L))
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 [1L; (-2L); 1L] ((-2L))
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 [1L; (-1L); (-1L); (-1L)] ((-3L))
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 [1L; (-1L); (-1L); 1L] ((-2L))
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 [1L; (-1L); 1L; (-1L)] ((-1L))
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 [1L; (-1L); (-1L); 2L] ((-2L))
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 [1L; 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; (-2L); 2L] ((-8L))
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-100000L); (-4L); (-3L); (-2L); (-2L)] ((-100056L))
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 [10L; (-20L); 30L; (-40L); 50L; 70L; (-80L); 90L; (-100L)] ((-100L))
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-9L); (-2L); (-1L)] ((-64L))
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 [(-10L); (-30L); (-30L); 40L; (-50L); 60L; (-70L); 80L; (-90L); 100L] ((-100L))
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 [1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-2L))
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 [(-10L); (-30L); (-30L); 40L; (-50L); 60L; (-70L); 81L; (-90L); 100L] ((-99L))
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 [(-10L); (-9L); (-7L); (-6L); (-5L); (-3L); (-9L); (-100L); (-2L); (-1L); (-5L)] ((-157L))
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 [1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-2L))
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 [1L; (-2L); 3L; (-4L); 5L; (-80L); (-6L); 7L; (-8L); 9L; (-10L)] ((-88L))
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 [(-8L); (-9L); 20L; (-30L); 40L; (-50L); 60L; (-70L); 80L; (-90L); 100L] ((-90L))
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L); (-10L)] ((-65L))
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 [(-1L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-9L); 10L; (-7L)] ((-9L))
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L; 1L] ((-1L))
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 [(-9L); (-10L); (-30L); (-30L); 40L; (-50L); 60L; 81L; (-90L); 100L] ((-90L))
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 [1L; (-2L); 3L; (-4L); 4L; (-6L); 7L; (-8L); 9L; 4L; (-3L); 2L; (-1L)] ((-8L))
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 [(-8L); (-9L); 20L; (-30L); 40L; (-50L); 60L; 80L; (-70L); 80L; (-90L); 100L] ((-90L))
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 [1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-1L))
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 [100L; (-10L); (-30L); (-50000L); (-30L); 40L; (-50L); 60L; (-70L); 80L; (-90L); 100L] ((-50100L))
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 [(-9L); 20L; (-30L); 40L; (-50L); 60L; (-70L); 80L; (-90L); 100L; (-30L); (-30L)] ((-90L))
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; (-1L); 1L; (-1L); (-70L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L; 1L] ((-72L))
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; 0L; 1L; (-1L); 90L; 0L; 1L; (-1L); 1L; (-1L); (-70L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L; 1L; (-1L)] ((-72L))
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 [1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 2L; (-1L)] ((-1L))
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L)] ((-100000L))
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L); (-10L); (-8L)] ((-73L))
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 [1L; (-6L); (-3L); (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; 8L; (-2L); 2L] ((-15L))
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 [(-10L); (-9L); (-7L); (-6L); (-5L); (-3L); (-9L); (-100L); (-2L); (-1L); (-5L); (-7L)] ((-164L))
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 [(-3L); 1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; (-3L); 2L; (-1L)] ((-8L))
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 4L; (-3L); 2L; (-1L); 4L] ((-8L))
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 [(-100L); 50L; (-50L); 100L; (-100L); 50L; 2L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L] ((-100L))
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-2L))
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 [(-10L); 20L; (-30L); 40L; (-50L); 60L; 5L; 80L; (-90L); 100L; 80L; 80L] ((-90L))
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 [50L; (-50L); 100L; (-100L); 50L; 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L] ((-100L))
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 [1L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; (-2L); 2L] ((-8L))
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 [(-10L); (-30L); 40L; (-50L); 60L; (-70L); 80L; (-90L); 100L] ((-90L))
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; (-1L); 1L; 0L; (-1L); (-70L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L; 1L] ((-72L))
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-1L))
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; (-1L); 1L; (-1L); (-70L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L; 1L; 1L] ((-72L))
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 [(-10L); (-9L); (-8L); (-6L); (-5L); (-4L); (-3L); (-2L); (-8L); (-1L); (-10L)] ((-66L))
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 [(-8L); (-9L); 20L; (-30L); 40L; (-50L); 60L; 80L; (-70L); 80L; (-90L); 100L; 20L] ((-90L))
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 [1L; 0L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 [50L; (-50L); 100L; (-100L); 50L; 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L)] ((-100L))
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 [(-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); (-3L); 2L; (-1L); 4L] ((-11L))
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 [1L; (-30L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-30L))
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 [(-4L); (-10L); (-30L); 40L; (-50L); 60L; (-70L); (-70L); 80L; (-89L); 100L] ((-149L))
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 [1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-2L))
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 [(-9L); (-9L); 20L; (-30L); 40L; (-50L); 60L; (-70L); 80L; (-90L); 100L] ((-90L))
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 [1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-1L))
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 [(-1L); 2L; 4L; (-5L); 6L; (-7L); 8L; (-9L); 10L] ((-9L))
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 [10L; (-20L); 30L; (-40L); 3L; 50L; (-60L); 70L; (-80L); 90L; (-100L); 10L] ((-100L))
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 [1L; (-4L); 30L; 5L; (-6L); 7L; (-8L); 9L; 4L; (-2L); 2L] ((-8L))
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 [(-10L); (-29L); (-30L); (-50000L); (-30L); 40L; (-50L); 60L; (-70L); 80L; (-90L); 100L] ((-50129L))
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 [(-10L); (-9L); (-8L); (-7L); (-5L); (-60L); (-3L); (-9L); (-2L); (-1L); (-5L)] ((-119L))
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 [(-3L); 1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 4L; (-3L); 2L; (-1L)] ((-8L))
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-100000L); (-4L); (-3L); (-2L); (-2L); (-9L)] ((-100065L))
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 [1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-20L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-20L))
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 [(-2L); 3L; (-4L); 50000L; 5L; (-6L); 7L; (-8L); (-3L); 2L; (-1L); 4L] ((-11L))
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); (-10L); (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L)] ((-150010L))
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 [10L; (-20L); 30L; (-40L); 50L; 70L; (-80L); 90L; (-100L); 50L] ((-100L))
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-9L); (-2L); (-2L); (-1L)] ((-66L))
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 [(-10L); (-9L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L)] ((-47L))
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 [1L; (-70L); (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 2L; (-1L)] ((-71L))
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 [10L; 10L; (-20L); 30L; (-40L); 50L; (-60L); 70L; (-80L); 90L; (-100L)] ((-100L))
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 [3L; (-8L); (-9L); (-8L); (-7L); (-5L); (-60L); (-3L); (-9L); (-2L); (-1L); (-5L); (-8L)] ((-125L))
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 [(-10L); (-30L); (-50L); 60L; (-70L); 80L; (-90L); 100L] ((-110L))
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 [1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; 7L; 2L; (-1L)] ((-1L))
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 0L; 1L; (-1L); 1L; (-1L); (-70L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L; 1L; 1L; (-1L)] ((-72L))
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 [(-7L); (-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-9L); (-2L); (-1L); (-8L)] ((-76L))
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 [(-1L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-9L); 10L; (-7L); 10L] ((-9L))
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 [1L; (-29L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L)] ((-33L))
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 [(-8L); (-9L); 20L; (-30L); 40L; (-50L); 60L; 80L; (-70L); 80L; (-90L); 100L; 80L; 20L; (-50L)] ((-90L))
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; (-1L); 1L; (-1L)] ((-2L))
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 [(-10L); (-8L); (-9L); 20L; (-30L); 40L; (-50L); 60L; 80L; (-70L); 80L; (-90L); 100L] ((-90L))
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 [100000L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 49L; (-50L); 100L; (-100L); 50L; (-50L); 100L; 100L] ((-101L))
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L); (-8L)] ((-63L))
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 [(-8L); (-9L); 20L; (-30L); 21L; 40L; (-50L); 80L; 80L; (-90L); 100L; 20L; 80L] ((-90L))
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 [(-4L); 6L; 5L; (-6L); 7L; (-8L); 9L; 4L; (-2L); 2L] ((-8L))
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L); (-8L); (-8L)] ((-71L))
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 [1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L] ((-2L))
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 [1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 [(-10L); (-9L); (-8L); (-1L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L); (-9L)] ((-65L))
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 [(-9L); (-10L); (-30L); (-30L); 40L; (-50L); 0L; 60L; 81L; (-90L); 100L] ((-90L))
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 [10L; (-20L); 30L; (-40L); 3L; 50L; (-60L); 70L; (-21L); (-80L); 90L; (-100L); 10L] ((-111L))
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 [(-10L); (-28L); (-30L); (-50000L); (-30L); 40L; (-50L); 60L; (-70L); 80L; (-90L)] ((-50128L))
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 [(-1L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-7L); (-9L); 10L; (-7L)] ((-16L))
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 [(-3L); 2L; 1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; (-3L); 2L; (-1L)] ((-8L))
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 [1L; (-30L); (-29L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L)] ((-63L))
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 [(-2L); (-3L); (-4L); 50000L; 5L; (-6L); 7L; (-8L); (-3L); 2L; (-1L); 4L; (-8L)] ((-14L))
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-9L); (-2L); (-2L); (-1L); (-6L); (-5L)] ((-77L))
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 [(-3L); 1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 4L; (-3L); 2L; (-1L); (-1L)] ((-8L))
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 [1L; 30L; 1L; (-1L); 1L; (-1L); (-1L); 0L; (-1L); 1L; (-1L); 1L; (-1L)] ((-3L))
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L] ((-1L))
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 [30L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; 49L; (-50L); 100L] ((-100L))
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 [1L; (-1L); 1L; (-1L); (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L] ((-2L))
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 0L; 1L; (-1L); 1L; (-1L); (-70L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L; 1L; 1L; (-1L); 0L] ((-72L))
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 [100000L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 2L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 [2L; 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L)] ((-2L))
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; 6L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L)] ((-100000L))
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 [1L; (-29L); 3L; 4L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L)] ((-29L))
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-10L); 100000L; (-50000L); 50000L; (-100000L)] ((-100010L))
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 [(-10L); (-9L); (-7L); (-6L); (-5L); (-3L); (-9L); (-100L); (-1L); (-1L); (-5L)] ((-156L))
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 [(-8L); (-9L); 20L; (-30L); 40L; (-50L); (-9L); 60L; (-70L); 80L; (-90L); 100L] ((-90L))
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 [(-10L); (-10L); (-9L); (-7L); (-6L); (-5L); (-3L); (-9L); (-100L); (-2L); (-1L); (-5L)] ((-167L))
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 [1L; 50L; 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L)] ((-10L))
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 [(-3L); 1L; (-2L); 3L; 5L; (-6L); (-8L); 4L; (-3L); 2L; (-1L)] ((-14L))
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); (-100000L); (-100000L)] ((-250000L))
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 [(-9L); (-10L); (-30L); (-30L); 40L; (-90L); (-50L); 0L; 81L; (-90L); 100L] ((-188L))
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 [1L; (-2L); 3L; (-4L); 4L; (-6L); 7L; (-8L); 4L; (-3L); 2L; (-1L); (-8L)] ((-14L))
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-10L); 100000L; (-50000L); 50000L; (-100000L); (-50000L)] ((-150010L))
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 [1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); (-30L); (-1L)] ((-33L))
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 [(-10L); (-9L); (-8L); (-1L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); 100000L; (-1L); (-9L)] ((-55L))
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 [(-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); (-3L); (-3L); 2L; (-1L); 4L] ((-14L))
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 [(-8L); (-9L); 20L; (-30L); 40L; (-50L); 60L; (-70L); 80L; 100L] ((-70L))
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 [0L; (-1L); 1L; 1L; (-2L); (-1L); (-1L); 1L; (-1L); 1L; (-1L)] ((-4L))
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-29L); (-2L); (-1L); (-8L); (-8L)] ((-100L))
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 [1L; (-70L); (-1L); 1L; 1L; 0L; (-1L); 1L; (-1L); 0L; (-1L); 2L; (-1L)] ((-71L))
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 [(-8L); (-9L); 20L; (-30L); 40L; (-50L); 60L; 80L; (-70L); 80L; (-90L); 100L; 100L] ((-90L))
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 [(-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; (-1L); 1L; (-1L)] ((-2L))
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 [(-10L); (-9L); (-8L); (-1L); (-7L); (-6L); (-5L); 49L; (-3L); 50000L; (-2L); 100000L; (-1L); (-9L)] ((-46L))
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 [20L; (-30L); 40L; (-50L); (-9L); 60L; (-70L); 80L; (-90L); 100L] ((-90L))
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 [60L; 3L; (-4L); 50000L; 5L; (-6L); 7L; (-8L); (-3L); 2L; (-1L); 60L] ((-11L))
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 [(-30L); (-9L); 20L; (-30L); 40L; (-50L); 80L; (-70L); 80L; (-90L); 100L; 20L] ((-90L))
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 [(-10L); (-9L); (-7L); (-6L); (-5L); (-3L); (-9L); 6L; (-2L); (-1L); (-5L)] ((-51L))
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 [(-9L); (-10L); (-30L); 40L; (-90L); (-50L); 0L; 81L; (-90L); (-30L)] ((-188L))
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 [10L; (-20L); 30L; 50L; 70L; (-80L); 90L; (-100L)] ((-100L))
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 [1L; (-1L); 1L; 1L; (-1L); 0L; (-1L); 1L; (-1L); 1L] ((-2L))
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 [(-1L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 8L; 10L; (-7L)] ((-7L))
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 [(-2L); 3L; (-4L); 50000L; 5L; (-6L); 7L; (-8L); (-3L); 2L; (-1L); 4L; (-6L)] ((-12L))
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 [1L; 0L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 [1L; 1L; (-1L); 1L; 1L; (-1L); 1L; (-20L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-20L))
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 [(-9L); (-9L); 20L; (-30L); 40L; (-50L); 60L; (-70L); (-50000L); (-90L); 100L; 40L] ((-50160L))
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 [50L; (-50L); 100L; (-100L); (-99L); 50L; 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L] ((-199L))
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-10L); 100000L; (-50000L); 50000L; (-100000L); (-50000L); (-50000L)] ((-200010L))
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 [(-10L); (-30L); (-30L); 40L; (-50L); 60L; (-70L); (-90L); 100L; (-10L)] ((-180L))
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 [1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); (-30L); (-1L); (-1L)] ((-34L))
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 [(-10L); (-89L); (-9L); (-8L); (-7L); (-6L); (-5L); (-100000L); (-4L); (-3L); (-2L); (-2L); (-9L)] ((-100154L))
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-99L); (-3L); (-2L); (-1L); (-8L)] ((-162L))
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 [(-3L); 2L; 1L; (-2L); 3L; (-4L); (-50L); (-6L); 7L; (-8L); 9L; 4L; (-3L); 2L; (-1L)] ((-61L))
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 [(-1L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-7L); (-9L); 10L; (-7L); (-9L)] ((-22L))
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-30L); 1L; (-1L); 90L; 0L; 0L; 1L; (-1L); 1L; (-1L); (-70L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L; 1L; 1L; (-1L); 0L] ((-72L))
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 [30L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-101L); 50L; 49L; (-50L); 100L] ((-101L))
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 [3L; (-8L); (-9L); (-8L); (-7L); (-5L); (-3L); (-9L); (-2L); (-1L); (-5L); (-8L)] ((-65L))
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 [10L; (-20L); 30L; (-40L); 3L; 50L; 21L; 70L; (-80L); 90L; (-100L); 10L] ((-100L))
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 [10L; (-20L); 30L; (-40L); 50L; 70L; (-80L); (-29L); (-100L)] ((-209L))
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 [10L; (-20L); 30L; (-40L); 3L; 50L; (-60L); 70L; (-80L); 90L; 10L; (-100L)] ((-100L))
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 [3L; (-8L); (-9L); (-9L); (-7L); (-5L); (-60L); (-3L); (-9L); (-2L); (-1L); (-5L); (-8L)] ((-126L))
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 [1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; (-1L); 1L; (-1L); 1L; (-1L); 0L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); 1L] ((-3L))
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 [50L; (-50L); 100L; (-100L); (-99L); 50L; 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; 50L; (-50L); 100L] ((-199L))
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 [(-10L); (-2L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-9L); (-2L); (-1L); (-2L); (-1L)] ((-60L))
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 0L; 1L; (-1L); 1L; (-1L); (-70L); (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L; 1L; 1L; (-1L)] ((-72L))
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 [10L; (-20L); 30L; (-40L); 50L; (-60L); 70L; (-80L); 90L; 10L] ((-80L))
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 [3L; (-8L); (-9L); (-9L); (-7L); (-5L); (-60L); (-9L); (-2L); (-1L); (-5L); (-8L)] ((-123L))
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 [1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-2L))
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 [(-1L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-9L); 10L; 8L] ((-9L))
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 [1L; 0L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; (-1L); (-2L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-3L))
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 [100000L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 2L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 2L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 [2L; (-1L); 0L; 1L; 1L; (-1L); 1L; (-100L); 1L; (-1L); 1L; (-1L)] ((-100L))
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 [(-3L); 1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; (-3L); 2L; (-1L); 9L] ((-8L))
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-8L); (-1L); (-10L)] ((-73L))
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 [1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-6L); 2L; (-1L)] ((-6L))
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 [(-1L); (-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; (-1L); 1L; (-1L)] ((-3L))
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 [3L; (-8L); (-9L); (-7L); (-5L); (-60L); (-9L); (-2L); (-1L); (-5L); (-8L)] ((-114L))
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 [(-10L); (-9L); (-7L); (-6L); (-5L); (-9L); (-9L); (-100L); (-2L); (-1L); (-5L)] ((-163L))
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; 50L] ((-100L))
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 [(-10L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); 50L; (-1L); (-8L)] ((-45L))
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 [1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 49L; (-20L); 1L; (-1L); 1L; (-1L); 1L; (-1L)] ((-20L))
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 [(-8L); (-9L); 20L; (-30L); 40L; (-50L); 60L; 80L; (-70L); 80L; (-90L); 100L; (-50L)] ((-90L))
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 [1L; (-2L); 3L; 5L; (-6L); 7L; (-8L); 4L; (-3L); 2L; (-1L); 4L] ((-8L))
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 [1L; (-2L); 3L; 3L; (-4L); 4L; (-6L); 7L; (-8L); 9L; 4L; (-3L); 2L; 3L; (-1L)] ((-8L))
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 [(-1L); 2L; (-3L); 4L; (-6L); (-5L); 6L; (-7L); 8L; (-9L); 10L] ((-13L))
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 [(-3L); 1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 5L; 2L; (-1L)] ((-8L))
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 [(-10L); (-9L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); 50L; (-1L); (-8L)] ((-46L))
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L] ((-1L))
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 [(-10L); 50L; (-30L); (-5L); 40L; (-50L); 60L; (-70L); 81L; (-90L); 100L] ((-90L))
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 [(-8L); (-9L); 20L; 40L; (-50L); 60L; (-70L); 80L; 100L] ((-70L))
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 [(-100L); 50L; (-21L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; 50L] ((-121L))
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 [1L; (-1L); 1L; 1L; (-1L); 0L; (-99L); (-1L); 1L; (-1L); 1L] ((-101L))
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 [(-10L); (-10L); (-9L); (-7L); (-6L); (-5L); (-3L); (-9L); (-100L); (-2L); (-1L); (-4L)] ((-166L))
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 [(-9L); 20L; (-30L); 40L; (-50L); 60L; (-70L); 80L; (-90L); 100L; (-30L); (-30L); (-30L)] ((-90L))
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 [(-10L); (-9L); (-7L); (-6L); (-5L); (-4L); (-3L); (-9L); (-2L); (-1L)] ((-56L))
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 [(-10L); (-30L); (-50L); 60L; (-70L); (-7L); (-90L); 100L] ((-197L))
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 [10L; (-20L); 30L; (-40L); 50L; 70L; (-79L); 90L; (-100L); 50L] ((-100L))
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 [1L; 2L; 2L; 5L; (-80L); (-6L); 7L; (-8L); 9L; (-10L)] ((-88L))
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 [(-4L); 6L; 5L; (-6L); 6L; (-8L); 9L; 4L; (-2L); 2L; (-4L)] ((-8L))
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 [50L; (-50L); 100L; (-100L); 50L; 100L; (-100L); 50L; (-50L); 100L; 50L; (-50L); 49L; 100L; (-100L); 50L; (-50L)] ((-100L))
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 [1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; (-1L); (-89L); (-1L); 1L; (-1L); 0L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); 1L] ((-93L))
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L)] ((-2L))
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 [(-70L); (-1L); 1L; 0L; (-1L); 1L; (-1L); 1L; (-1L); 2L; (-1L)] ((-71L))
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 [(-3L); 1L; (-2L); 5L; (-6L); 4L; (-3L); 2L; (-1L); (-1L)] ((-6L))
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 [(-10L); (-9L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); 50L; (-1L); 9L; 9L] ((-46L))
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 [1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); 1L; (-1L)] ((-2L))
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 [1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-6L); 2L; (-1L); (-1L)] ((-6L))
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 [(-8L); (-9L); (-30L); 40L; (-50L); 60L; 80L; (-70L); 80L; (-90L); 100L; 100L] ((-90L))
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 [(-10L); (-89L); (-9L); (-8L); (-7L); (-6L); (-5L); (-100000L); (-4L); (-3L); (-2L); (-2L); (-9L); (-9L)] ((-100163L))
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 [(-100L); 50L; (-21L); (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; 51L] ((-121L))
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 [3L; (-8L); (-9L); (-8L); (-7L); (-5L); (-60L); (-3L); (-2L); (-1L); (-5L); (-8L); (-8L)] ((-124L))
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 [(-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); (-2L); 1L; (-1L); 0L; (-1L); 1L; (-1L)] ((-4L))
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 [1L; 3L; (-4L); 5L; (-6L); 7L; (-6L); (-8L); 9L; 4L; (-2L); 2L; 5L] ((-14L))
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 [10L; (-20L); 30L; (-40L); 50L; 70L; (-80L); 90L; (-100L); 50L; 50L] ((-100L))
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 [(-10L); (-30L); (-50L); 60L; (-70L); (-7L); (-90L); 100L; (-70L)] ((-197L))
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 [(-10L); (-9L); (-7L); (-6L); (-5L); (-3L); (-70L); (-100L); (-2L); (-1L); (-5L); (-7L)] ((-225L))
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 [(-8L); (-9L); 20L; 40L; (-50L); 60L; (-70L); 80L; 100L; (-9L)] ((-70L))
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 [50L; (-50L); 100L; (-100L); 50L; 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 99L; 50L] ((-100L))
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; 0L; (-99L); (-1L); 90L; 0L; 1L; (-1L); 1L; (-1L); (-70L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L; 1L; (-1L); 1L] ((-100L))
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 [1L; (-1L); 1L; 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-2L))
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 [100000L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; (-7L); (-1L); 1L; (-1L); 1L; 0L; 1L; (-1L); 2L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-8L))
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 [1L; 1L; (-1L); 1L; (-50000L); (-1L); 1L; (-1L); 1L; 0L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-50001L))
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 [(-10L); (-9L); (-7L); (-6L); (-3L); (-70L); (-2L); (-1L); (-5L); (-7L)] ((-120L))
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 [1L; (-1L); (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; 0L; (-99L); (-1L); 90L; 0L; 1L; (-1L); 1L; (-1L); (-70L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L; 1L; (-1L); 1L] ((-100L))
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 50000L; 100000L; (-50000L); (-10L); (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L)] ((-150010L))
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 [(-1L); 1L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); (-2L); 1L; (-1L); 0L; (-1L); 1L; (-79L); (-1L)] ((-83L))
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-21L); (-100000L); 100000L; (-50000L); (-100000L); (-100000L)] ((-250021L))
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 [(-1L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-7L); (-9L); 10L; (-7L); 4L; 10L] ((-16L))
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 [10L; (-20L); 30L; (-21L); (-40L); 50L; (-60L); 70L; (-21L); (-80L); 90L; (-100L); 10L] ((-112L))
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 [1L; (-4L); 30L; 5L; (-6L); 7L; (-8L); 9L; 4L; (-2L); 50L] ((-8L))
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 [1L; (-2L); 3L; (-4L); 4L; 100L; 7L; (-8L); 4L; (-3L); 2L; (-1L); (-8L)] ((-14L))
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 [10L; (-20L); 30L; (-21L); (-40L); (-60L); 70L; (-21L); (-80L); 90L; (-100L); 10L] ((-162L))
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 [(-8L); 20L; 40L; (-50L); 60L; (-70L); 80L; 100L] ((-70L))
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 [100L; (-10L); (-30L); (-50000L); (-30L); 40L; (-50L); 60L; (-70L); (-2L); 80L; 39L; (-90L); 100L; 100L] ((-50092L))
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 [1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-20L); 1L; (-1L); 1L; (-1L); (-4L); 1L; (-1L)] ((-24L))
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 [3L; (-8L); (-9L); (-9L); (-7L); (-5L); (-90L); (-60L); (-3L); (-9L); (-2L); (-1L); (-5L); (-8L)] ((-216L))
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-99L); (-3L); (-2L); (-1L); 30L; (-8L)] ((-154L))
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 [60L; 3L; (-4L); 5L; (-6L); 7L; (-5L); (-8L); (-3L); 2L; (-1L); 60L] ((-16L))
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 [(-10L); (-9L); (-7L); (-7L); (-6L); (-5L); (-4L); (-50000L); (-2L); (-2L); (-8L)] ((-50060L))
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 [(-10L); (-9L); (-7L); (-6L); (-5L); (-9L); (-9L); (-100L); (-2L); (-1L); (-5L); (-5L); (-9L)] ((-177L))
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 [(-1L); 2L; 4L; (-5L); 6L; 39L; (-7L); 8L; (-9L); 10L] ((-9L))
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 [1L; 0L; (-70L); (-1L); 1L; 1L; 0L; 1L; (-1L); 100000L; (-1L); 2L; (-1L)] ((-71L))
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 [(-10L); (-30L); (-30L); 40L; (-50L); 60L; (-70L); (-89L); (-90L); 100L; (-10L)] ((-269L))
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 [30L; (-100L); 50L; (-50L); 100L; (-100L); 50L; 100L; (-100L); 50L; (-50L); 100L; 51L; (-100L); 50L; (-50L); 100L; (-101L); 50L; 49L; (-50L); 100L; 30L] ((-101L))
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 [1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L)] ((-2L))
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 [(-1L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-9L); 10L; (-70L)] ((-70L))
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 [20L; (-30L); 40L; (-9L); 60L; (-70L); 80L; (-90L); 100L; 100L] ((-90L))
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; (-1L); 1L; (-1L); (-70L); (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L; 1L] ((-73L))
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 [1L; (-6L); (-3L); (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; 8L; (-2L); 2L; (-6L)] ((-15L))
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 [(-10L); 50L; (-30L); (-5L); 40L; (-50L); 60L; 50L; (-70L); 81L; (-90L); 100L] ((-90L))
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 [(-10L); (-9L); (-7L); (-6L); (-5L); 5L; (-3L); (-2L); 50L; (-1L); (-8L)] ((-37L))
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 [1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 4L; (-3L); 2L; 4L] ((-8L))
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 [3L; 49L; (-9L); (-9L); (-7L); (-5L); (-90L); (-60L); (-3L); (-9L); (-2L); (-1L); (-7L); (-8L)] ((-210L))
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 [(-1L); 2L; (-3L); 4L; (-5L); 6L; (-50L); 8L; (-7L); (-9L); 10L; (-7L)] ((-58L))
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 [1L; (-4L); 30L; 5L; (-6L); 7L; (-8L); 9L; 4L; (-2L); 50L; 1L] ((-8L))
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L; (-1L); 1L] ((-1L))
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 [(-10L); (-30L); (-50L); 60L; (-70L); (-7L); (-90L); 100L; 100L] ((-197L))
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 [1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; 2L; (-1L); 1L; (-1L); 1L; (-1L); 90L; (-1L); (-89L); (-1L); 1L; (-1L); 0L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); 1L; 1L] ((-93L))
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 [10L; (-20L); 30L; 70L; (-78L); 90L; (-100L); 50L] ((-100L))
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 [(-70L); (-1L); 1L; 0L; (-1L); (-8L); 1L; (-1L); 1L; (-1L); 2L; (-1L)] ((-79L))
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 [(-3L); 1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; (-3L); (-1L)] ((-8L))
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 [1L; (-1L); 1L; (-1L); (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L; 0L] ((-2L))
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 [20L; (-30L); 40L; (-9L); 60L; (-70L); 39L; 80L; (-90L); 100L; 100L; (-90L)] ((-90L))
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 [(-1L); 0L; (-1L); 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); (-2L); 1L; (-1L); 0L; (-1L); 1L; (-1L)] ((-5L))
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 [(-3L); 1L; (-2L); (-4L); 5L; (-6L); 7L; (-8L); 4L; (-3L); 2L; (-1L)] ((-10L))
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 [100000L; 1L; (-1L); 1L; (-2L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; (-7L); (-1L); (-70L); 1L; (-1L); 1L; 0L; 1L; (-1L); 2L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-78L))
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 [100000L; 1L; (-1L); 1L; 1L; (-1L); 1L; 2L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 2L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 [1L; (-4L); 30L; 5L; 100000L; (-6L); 7L; (-8L); 9L; 4L; (-2L); 50L] ((-8L))
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 [(-1L); 2L; (-3L); 4L; (-5L); 6L; (-7L); (-90L); (-9L); 10L] ((-106L))
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 [100L; (-10L); (-30L); (-50000L); (-30L); 40L; (-50L); 60L; (-70L); (-2L); 80L; 39L; 100L; 100L] ((-50092L))
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-10L); 100000L; (-50000L); 50000L; (-100000L); (-50000L); (-50000L); 50000L] ((-200010L))
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 [(-8L); (-9L); 20L; (-30L); 40L; (-50L); 60L; 80L; (-9L); (-70L); 80L; (-90L); 100L] ((-90L))
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 [10L; (-20L); 30L; 1L; 70L; (-78L); 90L; (-100L); 50L] ((-100L))
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 [1L; (-1L); 1L; 1L; (-1L); 1L; (-20L); 1L; (-1L); 21L; 1L; (-1L); 1L; (-1L)] ((-20L))
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 [(-10L); (-9L); (-7L); (-6L); (-5L); (-9L); (-9L); (-100L); (-2L); (-1L)] ((-158L))
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 [(-9L); (-7L); (-6L); (-5L); 5L; (-2L); 50L; (-1L); (-8L)] ((-27L))
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 [1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); (-1L); 1L; (-1L); 1L; (-1L); (-1L)] ((-4L))
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 [(-10L); (-9L); (-8L); (-7L); (-5L); (-60L); (-3L); 1L; (-2L); (-1L); (-5L)] ((-109L))
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 [1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L] ((-2L))
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 [10L; (-4L); (-20L); 30L; (-40L); 50L; 70L; (-80L); 90L; (-100L); 50L] ((-100L))
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 [(-8L); (-9L); 40L; (-50L); 60L; (-70L); 100L; (-50L)] ((-70L))
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 [1L; (-6L); (-3L); (-4L); 5L; (-6L); 7L; (-8L); 9L; 4L; 8L; (-2L); 2L; 9L] ((-15L))
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 [(-1L); 2L; 4L; (-5L); 6L; (-7L); 8L; (-7L); (-9L); 10L; (-7L); 4L; 10L; 2L] ((-16L))
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 [1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-2L))
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 [(-20L); 30L; 50L; 70L; (-80L); 90L; (-100L)] ((-100L))
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 [100000L; 1L; (-1L); 1L; (-2L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; (-7L); (-1L); (-70L); 1L; (-1L); 1L; 100000L; 0L; 1L; (-1L); 2L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-78L))
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 [(-100L); 50L; (-21L); (-50L); 100L; (-100L); 50L; (-50L); (-99L); (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; 50L] ((-320L))
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 [100000L; 1L; (-1L); 1L; 99L; (-1L); 1L; 2L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 2L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 [100000L; (-50000L); 50000L; 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50L; 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); (-100000L); (-100000L)] ((-250000L))
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); (-10L); 100000L; (-3L); (-50000L); 50000L; (-100000L); (-50000L); (-50000L)] ((-200013L))
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 [1L; 1L; (-1L); 1L; 1L; (-1L); 1L; (-20L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L)] ((-20L))
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 [(-10L); (-9L); (-8L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L); (-10L); (-8L); (-10L)] ((-76L))
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 [1L; (-2L); 3L; 5L; (-6L); 7L; (-8L); 4L; (-3L); 2L; (-1L); 4L; (-2L); 4L] ((-8L))
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 [10L; (-20L); 30L; (-40L); 50L; 70L; (-80L); (-29L); (-100L); 50L; (-29L)] ((-209L))
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 [(-1L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-9L); 10L; (-7L); 10L; 2L] ((-9L))
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; 0L; 1L; (-1L); 90L; 0L; 1L; (-1L); 1L; (-1L); (-70L); (-1L); (-101L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L; 1L; (-1L)] ((-174L))
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 [1L; 1L; 1L; (-1L); 1L; (-20L); 1L; (-1L); 21L; 1L; (-1L); 1L; (-1L)] ((-20L))
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 [(-1L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-9L); 10L; 6L; 4L] ((-9L))
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 [1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); (-4L); 1L; (-1L)] ((-5L))
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L; 1L; (-1L)] ((-1L))
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 [(-10L); 50L; (-30L); (-5L); 40L; (-50L); 60L; (-70L); 81L; (-2L); 100L] ((-70L))
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 [(-10L); (-9L); (-7L); (-6L); (-5L); (-3L); (-9L); (-100L); (-2L); (-1L); (-7L)] ((-159L))
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-1L); (-10L); (-3L)] ((-68L))
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 [50L; (-50L); 100L; (-100L); (-99L); 50L; 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; 50L; (-50L); 100L; (-100L)] ((-199L))
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 [10L; (-20L); 30L; 50L; (-60L); 70L; (-80L); 90L; 10L] ((-80L))
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 [3L; (-8L); (-9L); (-8L); (-7L); (-5L); (-60L); (-3L); (-9L); (-2L); (-1L); (-5L); (-8L); (-5L); (-5L)] ((-135L))
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L; 1L; (-1L)] ((-1L))
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L] ((-2L))
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 [(-1L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-9L); 10L; (-7L); 10L; 2L; 10L] ((-9L))
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 [(-9L); (-9L); 20L; (-30L); 40L; (-50L); 60L; (-70L); (-8L); (-50000L); (-90L); 100L; 40L; (-8L)] ((-50168L))
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 [40L; 50L; (-30L); (-5L); 40L; 60L; (-70L); (-71L); 81L; (-90L); 100L] ((-150L))
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 [(-1L); 2L; 4L; (-50L); (-5L); 6L; (-7L); 8L; (-9L); 10L; (-7L); 10L; 2L] ((-57L))
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 [(-10L); (-30L); 40L; (-50L); 60L; (-70L); (-70L); 80L; (-89L); 60L] ((-149L))
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 [100L; (-10L); (-30L); (-30L); (-50L); 60L; (-70L); (-2L); 80L; 39L; 100L; 100L; (-30L)] ((-132L))
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 [10L; (-101L); (-20L); 30L; 1L; 70L; (-100000L); 90L; (-100L); 50L] ((-100030L))
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 [60L; 3L; (-4L); 50000L; 5L; (-6L); 7L; (-8L); (-3L); 2L; (-1L); 60L; 2L] ((-11L))
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 [(-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 0L; (-1L); 0L; (-1L)] ((-3L))
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 [(-9L); (-9L); 20L; (-30L); 40L; (-50L); 60L; (-70L); 80L; (-90L); 100L; (-30L)] ((-90L))
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 [10L; (-20L); 30L; (-21L); (-40L); 50L; (-60L); 70L; (-21L); (-80L); 90L; (-100L); 10L; 10L] ((-112L))
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 [100000L; (-1L); 1L; (-2L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; (-7L); (-1L); (-70L); 1L; (-1L); 1L; 0L; 1L; (-1L); 2L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-78L))
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 [1L; 50L; 3L; (-4L); (-10L); 5L; (-6L); 7L; (-8L); 9L; (-10L)] ((-17L))
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 [(-8L); (-49L); (-9L); (-30L); 40L; (-50L); 60L; 80L; (-70L); 80L; (-90L); 100L; 100L] ((-106L))
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 [30L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 80L; 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; 49L; (-50L); 100L] ((-100L))
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 [50L; (-50L); 100L; (-100L); 50L; 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 99L; 50L; (-50L)] ((-100L))
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 [1L; (-3L); (-4L); 5L; 1L; (-6L); 7L; (-8L); 9L; 4L; (-2L); 2L; 9L] ((-8L))
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 [(-8L); (-9L); 40L; (-50L); 60L; (-70L); (-50L)] ((-120L))
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 [(-4L); 6L; 5L; (-6L); (-8L); 9L; 4L; (-2L); 2L] ((-14L))
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 [100000L; (-50000L); 50000L; 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50L; 50000L; (-100000L); 50000L; 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); (-100000L); (-100000L)] ((-250000L))
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 [(-10L); (-9L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); 50L; (-1L); (-8L); (-6L)] ((-46L))
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 [1L; (-1L); 21L; 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-1L))
    printfn "ok 949 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 950 [(-70L); (-1L); 1L; 0L; (-1L); (-8L); 1L; (-1L); 1L; (-1L); 2L; (-1L); (-1L)] ((-79L))
    printfn "ok 950 HEP_OK_TOKEN"
    check 951 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 0L; 1L; (-1L); 1L; (-1L); (-70L); (-1L); 1L; (-1L); 1L; (-1L); 1L; (-2L); (-1L); 1L; (-1L); 1L; 0L; 1L; 1L; (-1L)] ((-74L))
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 [1L; (-1L); 1L; 1L; (-1L); 1L; (-20L); 1L; (-1L); 21L; 10L; (-1L); 1L; (-1L)] ((-20L))
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 [(-1L); 2L; (-3L); 4L; (-5L); 6L; (-7L); 10L; (-7L)] ((-7L))
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 [1L; 30L; 5L; (-6L); 7L; (-8L); 9L; 4L; (-2L); 50L] ((-8L))
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 [1L; (-29L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L); (-10L)] ((-43L))
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 [1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L; 2L; (-1L); 1L; (-1L); 1L; (-1L); 90L; (-1L); (-89L); 0L; 1L; (-1L); 0L; 0L; 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L); 1L; 1L] ((-91L))
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 [10L; (-20L); (-21L); (-40L); 50L; (-60L); 70L; (-21L); (-21L); (-80L); 90L; (-100L); 10L] ((-153L))
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 [1L; (-1L); 1L; 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L); 1L; 1L] ((-2L))
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 [2L; 1L; (-1L); 1L; 1L; (-1L); (-8L); 1L; (-1L); (-1L); 1L; (-1L); 1L; (-1L)] ((-10L))
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 [(-10L); (-9L); (-8L); (-1L); (-1L); (-5L); 49L; (-3L); 50000L; (-9L); (-2L); 100000L; (-1L); (-9L)] ((-34L))
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 [(-8L); 20L; (-30L); 40L; (-50L); 60L; (-70L); 80L; 100L] ((-70L))
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 [10L; (-20L); 30L; (-21L); (-39L); 50L; (-60L); 70L; (-21L); (-80L); 90L; (-100L); 10L; (-100L)] ((-201L))
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 2L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 81L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); (-1L)] ((-2L))
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 [50L; (-50L); 100L; (-100L); (-99L); 50L; 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; 50L; (-50L); 100L; 50L] ((-199L))
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 [1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 0L; (-1L); (-7L); (-1L); 1L; (-1L); 1L] ((-9L))
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 [60L; 3L; (-4L); 50000L; 5L; (-6L); 7L; (-8L); (-3L); 2L; (-1L); 60L; 2L; (-6L)] ((-11L))
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 [(-10L); (-10L); (-9L); (-7L); (-6L); (-5L); (-3L); (-8L); (-100L); (-2L); (-1L); (-4L)] ((-165L))
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 [1L; (-1L); 1L; 0L; (-1L); 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 90L; 0L; 1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 89L; 1L; 0L] ((-1L))
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 [1L; (-2L); (-4L); 5L; (-6L); 7L; (-8L); 9L; (-10L)] ((-10L))
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 [100L; (-10L); (-30L); (-50000L); (-30L); 40L; (-50L); 60L; (-70L); (-2L); 80L; 39L; 100L; 100L; (-50000L)] ((-99773L))
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 [(-4L); 6L; 5L; (-6L); 7L; (-8L); 9L; 4L; (-2L); 2L; (-6L)] ((-8L))
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 [(-1L); 2L; (-71L); 4L; (-5L); 6L; (-50L); 8L; (-7L); (-9L); (-71L); 10L; (-7L)] ((-195L))
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 [(-8L); 101L; (-8L); 20L; 40L; (-50L); 60L; 80L; 100L; (-9L)] ((-50L))
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 [(-30L); (-9L); 20L; (-30L); 40L; (-50L); 80L; 80L; (-90L); 100L; 20L] ((-90L))
    printfn "ok 974 HEP_OK_TOKEN"
    check 975 [3L; (-8L); (-9L); (-9L); (-7L); (-5L); (-60L); (-3L); (-9L); (-2L); (-1L); (-5L); (-8L); 3L; (-9L); (-2L); (-8L)] ((-142L))
    printfn "ok 975 HEP_OK_TOKEN"
    check 976 [89L; (-10L); (-9L); (-7L); (-6L); (-3L); (-70L); (-2L); 49L; (-5L); (-7L)] ((-107L))
    printfn "ok 976 HEP_OK_TOKEN"
    check 977 [100000L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-2L); (-1L); 90L; 0L; 1L; (-7L); (-1L); 1L; (-1L); 1L; 0L; 1L; (-1L); 2L; (-1L); 1L; (-1L); 1L; (-1L); 0L; 100000L] ((-8L))
    printfn "ok 977 HEP_OK_TOKEN"
    check 978 [(-10L); (-9L); (-8L); (-7L); (-5L); (-60L); (-3L); (-9L); (-2L); 30L; (-5L)] ((-113L))
    printfn "ok 978 HEP_OK_TOKEN"
    check 979 [1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; (-20L); 1L; (-1L); (-19L); 1L; (-1L); 1L; (-1L)] ((-39L))
    printfn "ok 979 HEP_OK_TOKEN"
    check 980 [(-10L); (-9L); (-8L); (-7L); (-6L); (-5L); (-4L); (-3L); (-2L); (-8L); (-1L); (-10L); (-6L)] ((-79L))
    printfn "ok 980 HEP_OK_TOKEN"
    check 981 [10L; (-20L); 30L; (-40L); 3L; 50L; (-60L); 70L; (-80L); (-100L); 10L] ((-180L))
    printfn "ok 981 HEP_OK_TOKEN"
    check 982 [20L; (-30L); (-50L); 60L; (-70L); 80L; (-90L); 100L] ((-100L))
    printfn "ok 982 HEP_OK_TOKEN"
    check 983 [(-1L); 2L; 80L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-9L); 10L; 8L; (-7L)] ((-9L))
    printfn "ok 983 HEP_OK_TOKEN"
    check 984 [(-10L); (-9L); (-7L); (-7L); (-6L); (-5L); (-50000L); (-2L); (-2L); (-8L)] ((-50056L))
    printfn "ok 984 HEP_OK_TOKEN"
    check 985 [(-10L); (-10L); (-6L); (-5L); (-3L); (-9L); (-100L); (-2L); (-1L); (-4L)] ((-150L))
    printfn "ok 985 HEP_OK_TOKEN"
    check 986 [3L; (-8L); (-9L); (-9L); (-7L); (-5L); (-60L); (-9L); (-2L); (-1L); (-5L); (-8L); (-60L)] ((-183L))
    printfn "ok 986 HEP_OK_TOKEN"
    check 987 [(-10L); (-30L); (-30L); 40L; (-50L); 60L; (-70L); 81L; (-90L)] ((-99L))
    printfn "ok 987 HEP_OK_TOKEN"
    check 988 [20L; (-50L); 60L; (-70L); 80L; (-90L); 100L; 20L] ((-90L))
    printfn "ok 988 HEP_OK_TOKEN"
    check 989 [1L; 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L; 49L; (-20L); 1L; (-1L); 1L; (-1L); 1L; (-1L); 1L] ((-20L))
    printfn "ok 989 HEP_OK_TOKEN"
    check 990 [10L; (-20L); 30L; (-21L); (-39L); 50L; 70L; (-21L); (-80L); 90L; (-100L); 10L; (-100L); 90L] ((-201L))
    printfn "ok 990 HEP_OK_TOKEN"
    check 991 [(-1L); 2L; 80L; (-3L); 4L; (-5L); 6L; (-7L); 8L; (-9L); 10L; 8L; (-7L); (-9L)] ((-16L))
    printfn "ok 991 HEP_OK_TOKEN"
    check 992 [1L; (-4L); 6L; (-6L); 7L; (-8L); 9L; 4L; (-2L); 2L] ((-8L))
    printfn "ok 992 HEP_OK_TOKEN"
    check 993 [10L; (-20L); 30L; 50L; 70L; (-80L); 90L; 90L] ((-80L))
    printfn "ok 993 HEP_OK_TOKEN"
    check 994 [(-3L); 21L; 1L; (-2L); 3L; 5L; (-6L); 7L; (-8L); 4L; (-3L); 2L; (-1L)] ((-8L))
    printfn "ok 994 HEP_OK_TOKEN"
    check 995 [60L; 3L; (-4L); 5L; (-6L); 7L; (-5L); (-8L); (-3L); 2L; (-1L); 60L; (-6L); 3L] ((-16L))
    printfn "ok 995 HEP_OK_TOKEN"
    check 996 [10L; (-20L); 30L; (-40L); 3L; 50L; 21L; 70L; (-80L); 89L; (-100L); 10L] ((-100L))
    printfn "ok 996 HEP_OK_TOKEN"
    check 997 [10L; (-20L); 30L; 50L; 70L; 90L; (-100L)] ((-100L))
    printfn "ok 997 HEP_OK_TOKEN"
    check 998 [(-3L); 1L; (-2L); 3L; (-4L); 5L; (-6L); 7L; (-8L); 5L; 2L; (-1L); (-1L)] ((-8L))
    printfn "ok 998 HEP_OK_TOKEN"
    check 999 [(-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); 100L; (-100L); 50L; (-50L); (-50L); 100L; (-100L); 50L; (-50L); 100L; 50L] ((-150L))
    printfn "ok 999 HEP_OK_TOKEN"
    ()

let chunk0020 () =
    check 1000 [(-10L); (-10L); (-9L); (-7L); (-6L); (-5L); (-3L); (-9L); (-100L); 7L; (-1L); (-5L)] ((-159L))
    printfn "ok 1000 HEP_OK_TOKEN"
    check 1001 [(-8L); (-9L); 20L; (-30L); 40L; (-9L); 60L; 89L; (-70L); 80L; (-90L); 100L] ((-90L))
    printfn "ok 1001 HEP_OK_TOKEN"
    check 1002 [1L; (-1L); 1L; 1L; (-1L); 80L; 1L; (-1L); 1L; (-49L); 2L; (-1L)] ((-49L))
    printfn "ok 1002 HEP_OK_TOKEN"
    check 1003 [21L; (-1L); 1L; 1L; (-1L); 0L; (-1L); 1L; (-1L); 1L] ((-2L))
    printfn "ok 1003 HEP_OK_TOKEN"
    check 1004 [(-3L); 21L; 1L; (-2L); 3L; 5L; (-8L); (-6L); 7L; (-8L); 4L; (-3L); 2L; (-1L)] ((-15L))
    printfn "ok 1004 HEP_OK_TOKEN"
    check 1005 [3L; (-8L); (-9L); (-8L); (-7L); (-5L); (-60L); (-3L); (-9L); (-2L); (-1L); (-5L); (-8L); (-60L)] ((-185L))
    printfn "ok 1005 HEP_OK_TOKEN"
    check 1006 [20L; (-31L); 40L; (-9L); 60L; (-70L); 80L; (-90L); 100L; 100L; (-90L)] ((-90L))
    printfn "ok 1006 HEP_OK_TOKEN"
    check 1007 [(-2L); 6L; (-4L); 5L; (-6L); 7L; (-8L); (-3L); (-3L); 2L; (-1L); 4L] ((-14L))
    printfn "ok 1007 HEP_OK_TOKEN"
    check 1008 [20L; (-8L); (-10L); 20L; (-30L); 40L; (-50L); 60L; 80L; (-70L); 80L; (-90L); 100L; 80L; 20L; (-50L)] ((-90L))
    printfn "ok 1008 HEP_OK_TOKEN"
    check 1009 [100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 50000L; 100000L; (-50000L); (-10L); (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L; (-50000L); 50000L; (-100000L); 100000L] ((-150010L))
    printfn "ok 1009 HEP_OK_TOKEN"
    check 1010 [(-40L); (-10L); (-9L); (-7L); (-7L); (-6L); (-5L); (-50000L); (-2L); (-2L); (-8L)] ((-50096L))
    printfn "ok 1010 HEP_OK_TOKEN"
    check 1011 [10L; (-20L); 30L; (-21L); (-40L); 50L; (-60L); 50000L; 70L; (-21L); (-80L); 90L; (-100L); 10L; 10L] ((-111L))
    printfn "ok 1011 HEP_OK_TOKEN"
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
    chunk0020 ()
    printfn "OK"
    0
