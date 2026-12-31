module Test

open System
open Solution

let check (c: int) (arr: int64 list) (k: int64) (expected: int64) : unit =
    let result = addElements arr k
    if result <> expected then
        failwithf "case %d: addElements returned %d, expected %d" c result expected

let chunk0000 () =
    check 0 ([1L; (-2L); (-3L); 41L; 57L; 76L; 87L; 88L; 99L]) (3L) ((-4L))
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 ([111L; 121L; 3L; 4000L; 5L; 6L]) (2L) (0L)
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 ([11L; 21L; 3L; 90L; 5L; 6L; 7L; 8L; 9L]) (4L) (125L)
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 ([111L; 21L; 3L; 4000L; 5L; 6L; 7L; 8L; 9L]) (4L) (24L)
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 ([1L]) (1L) (1L)
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 ([98L; 87L; 76L; 65L; 54L; 43L; 32L; 21L; 10L]) (5L) (380L)
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 ([(-4L); 5L; 67L; 34L; 56L; 12L; 89L; 23L; 45L]) (7L) (259L)
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 ([100L; 200L; 300L; 400L; 500L; 600L]) (3L) (0L)
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 ([10L; 20L; 30L; 40L; 50L; 60L]) (1L) (10L)
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 ([(-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L)]) (4L) ((-10L))
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 ([9L; 10L; 11L; 100L; 200L; 300L]) (5L) (30L)
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 ([90L; 80L; 70L; 60L; 50L; 40L; 30L]) (3L) (240L)
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 ([1L; 11L; 22L; 99L; 100L; 999L]) (6L) (133L)
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 ([5L; 10L; 15L; 20L; 25L; 30L; 35L; 40L; 45L; 50L]) (10L) (275L)
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 ([101L; 202L; 303L]) (2L) (0L)
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 ([98L; 87L; 65L; 54L; 43L; 32L; 21L; 10L; 87L]) (5L) (347L)
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 ([100L; 199L; 300L; 400L; 500L; 600L]) (3L) (0L)
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 ([200L; 300L; 400L; 500L; 600L]) (3L) (0L)
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 ([(-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L)]) (3L) ((-6L))
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 ([100L; 199L; 300L; 400L; 500L; 600L]) (2L) (0L)
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 ([98L; 87L; 76L; 20L; 65L; 54L; 43L; 32L; 21L; 10L]) (5L) (346L)
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 ([98L; 87L; 76L; 20L; 65L; 54L; 43L; 32L; 21L; 10L; 87L]) (5L) (346L)
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 ([100L; 199L; 400L; 500L; 600L]) (2L) (0L)
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 ([(-4L); 5L; 67L; 34L; 56L; 12L; 23L; 87L]) (7L) (193L)
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 ([(-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-10L)]) (3L) ((-6L))
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 ([90L; 80L; 70L; 60L; 50L; 40L; 30L; 90L]) (3L) (240L)
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 ([(-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); 99L; (-10L)]) (3L) ((-6L))
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 ([100L; 199L; 300L; 400L; 500L; 600L; 600L]) (3L) (0L)
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 ([(-4L); 5L; 67L; 34L; 56L; 12L; 23L; 87L; 67L; 34L]) (7L) (193L)
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 ([101L; 303L]) (2L) (0L)
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 ([5L; 10L; 15L; 20L; (-2L); 25L; 30L; 35L; 40L; 45L; 50L]) (10L) (223L)
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 ([9L; 10L; 11L; 101L; 200L; 300L]) (6L) (30L)
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 ([5L; 10L; 15L; 20L; (-2L); 25L; 30L; 35L; 40L; 45L; 50L; (-2L)]) (10L) (223L)
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 ([(-4L); 5L; 67L; 34L; 56L; 12L; 23L; 87L; 67L]) (7L) (193L)
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 ([100L; 199L; 300L; 400L; 500L; 600L]) (1L) (0L)
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 ([100L; 199L; 400L; 9L; 500L; 600L]) (2L) (0L)
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 ([100L; 199L; 299L; 400L; 500L; 600L]) (3L) (0L)
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 ([5L; 21L; 10L; 15L; 20L; (-2L); 25L; 30L; 35L; 40L; 45L; 50L]) (10L) (199L)
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 ([5L; 21L; 10L; 15L; 20L; (-2L); 25L; 30L; 35L; 40L; 45L; 50L; 5L]) (10L) (199L)
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 ([100L; 199L; 300L; 400L; 500L; 600L; 300L]) (2L) (0L)
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 ([(-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); 99L; (-10L)]) (2L) ((-3L))
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 ([100L; 199L; 300L; 399L; 500L; 600L; 50L; 300L]) (1L) (0L)
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 ([9L; 10L; 11L; 100L; 200L; 300L]) (4L) (30L)
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 ([101L; 23L]) (2L) (23L)
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 ([(-7L); (-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); 99L; (-10L)]) (2L) ((-8L))
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 ([(-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L)]) (5L) ((-15L))
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 ([(-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); 99L; (-10L)]) (4L) ((-10L))
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 ([(-4L); 5L; 67L; 34L; 56L; 12L; 89L; 23L; 11L; 45L]) (7L) (259L)
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 ([100L; 199L; 300L; 400L; 500L; 600L; 300L]) (7L) (0L)
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 ([90L; 80L; 60L; 50L; 40L; 51L; 30L]) (3L) (230L)
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 ([(-1L); (-2L); (-3L); (-4L); (-5L); (-6L); 35L; (-8L)]) (5L) ((-15L))
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 ([304L; 101L; 303L]) (2L) (0L)
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 ([98L; 87L; 65L; 54L; 43L; 32L; 21L; 10L; 87L; 21L]) (6L) (379L)
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 ([9L; 10L; 100L; 200L; 10L; 300L; 10L]) (5L) (29L)
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 ([5L; 21L; 10L; 15L; 20L; (-2L); 25L; 30L; 35L; 40L; 45L; 50L; 5L; 10L]) (11L) (244L)
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 ([23L; 101L; 23L]) (2L) (23L)
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 ([90L; 80L; 70L; 60L; 50L; 40L; 30L]) (2L) (170L)
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 ([(-1L); (-2L); (-3L); 12L; (-5L); (-6L); 35L; (-8L)]) (5L) (1L)
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 ([(-4L); 5L; 67L; 34L; 56L; 12L; 89L; 23L; 11L; 45L]) (8L) (282L)
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 ([(-4L); 5L; 67L; 34L; 56L; 12L; 23L; 87L]) (6L) (170L)
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 ([101L; 23L]) (1L) (0L)
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 ([202L; 101L; 202L; 303L]) (2L) (0L)
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 ([(-4L); 5L; 67L; 34L; 56L; 12L; 23L; 87L; 67L; (-4L)]) (7L) (193L)
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 ([(-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); (-8L); (-9L); (-8L)]) (3L) ((-6L))
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 ([5L; 21L; 10L; 20L; (-2L); 25L; 30L; 35L; 40L; 45L; 50L]) (9L) (184L)
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 ([(-5L); 5L; 67L; 34L; 56L; 12L; 23L; 87L; 67L; 34L]) (7L) (192L)
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 ([5L; 21L; 10L; 15L; 20L; (-2L); 25L; 30L; 35L; 40L; 45L; 50L]) (12L) (294L)
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 ([90L; 80L; 70L; 60L; 50L; 40L; 30L; 90L; 70L]) (3L) (240L)
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 ([100L; 300L; 400L; 500L; 600L; 600L]) (1L) (0L)
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 ([5L; 10L; 15L; 20L; 24L; 30L; 35L; 40L; 45L; 50L]) (10L) (274L)
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 ([100L; 199L; 400L; 9L; 600L]) (2L) (0L)
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 ([98L; 87L; 76L; 20L; (-6L); 65L; 54L; 43L; 32L; 21L; 10L; 87L]) (5L) (275L)
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 ([90L; 23L; 70L; 60L; 50L; 40L; 30L]) (3L) (183L)
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 ([100L; 35L; 199L; 400L; 500L; 600L; 300L]) (2L) (35L)
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 ([5L; 21L; 10L; 15L; 20L; (-2L); 25L; 30L; 35L; 40L; 45L; 49L]) (11L) (244L)
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 ([5L; 10L; 15L; 20L; (-2L); 25L; 30L; 35L; 40L; 16L; 45L; 50L]) (11L) (239L)
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 ([100L; 199L; 300L; 400L; 500L; 600L; 600L; 199L]) (2L) (0L)
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 ([(-1L); (-2L); (-3L); (-4L); (-6L); (-7L); (-8L); (-9L)]) (4L) ((-10L))
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 ([(-1L); (-2L); (-3L); (-4L); (-6L); 16L; (-8L); (-9L)]) (4L) ((-10L))
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 ([60L; 101L; 303L]) (2L) (60L)
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 ([(-1L); (-2L); (-3L); (-4L); (-5L); (-6L); (-7L); 99L; (-10L)]) (5L) ((-15L))
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 ([98L; 87L; 76L; 20L; (-6L); 65L; 43L; 32L; 21L; 10L; 87L]) (5L) (275L)
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 ([100L; 199L; 300L; 400L; 500L; 600L; 300L]) (1L) (0L)
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 ([98L; 87L; 76L; 20L; (-6L); 54L; 43L; 32L; 21L; 10L; 87L]) (5L) (275L)
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 ([100L; 35L; 199L; 400L; 500L; 600L; 300L; 199L]) (5L) (35L)
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 ([5L; 21L; 10L; 20L; (-2L); 25L; 30L; 35L; 40L; 45L; 50L]) (10L) (229L)
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 ([100L; 35L; 199L; 501L; 400L; 500L; 600L; 300L]) (1L) (0L)
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 ([50L; 9L; 100L; 200L; 10L; 300L; 10L]) (5L) (69L)
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 ([100L; 35L; 199L; 400L; 500L; 600L; 500L; 300L; 199L]) (2L) (35L)
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 ([5L; 21L; 10L; 15L; 20L; 70L; 25L; 30L; 35L; 40L; 45L; 50L]) (10L) (271L)
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 ([(-5L); 5L; 67L; 34L; 56L; 12L; 23L; 87L; 67L; 34L; 12L]) (6L) (169L)
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 ([5L; 21L; 10L; 15L; 20L; (-2L); 25L; 30L; 35L; 40L; 45L; 50L]) (11L) (244L)
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 ([23L; 100L; 101L; 23L]) (2L) (23L)
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 ([98L; 87L; 76L; 20L; 65L; 54L; 43L; 32L; 21L; 10L; 87L; 87L; 54L]) (5L) (346L)
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 ([(-2L); (-3L); (-4L); (-5L); (-6L); (-7L); 99L; (-10L)]) (4L) ((-14L))
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 ([5L; 21L; 10L; 15L; 20L; 70L; 25L; 30L; 35L; 40L; 45L; 50L; 40L]) (10L) (271L)
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 ([100L; 199L; 300L; 400L; (-7L); 600L; 300L]) (7L) ((-7L))
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 ([(-4L); 5L; 67L; 56L; 12L; 23L; 87L; 67L]) (7L) (246L)
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 ([200L; 301L; 400L; 500L; 600L]) (2L) (0L)
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 ([(-1L); (-2L); (-3L); (-4L); (-5L); (-6L); 8L; 99L; (-10L)]) (3L) ((-6L))
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 ([100L; 199L; 300L; 32L; 400L; 500L; 600L]) (3L) (0L)
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 ([90L; 80L; 70L; 60L; 50L; 40L; 31L]) (3L) (240L)
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 ([5L; 21L; 10L; 15L; 20L; (-2L); 25L; 30L; 35L; 40L; 45L; 5L]) (10L) (199L)
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 ([5L; 21L; 10L; 15L; 20L; (-2L); 25L; 30L; 35L; 40L; 45L; 50L; 5L; 25L]) (11L) (244L)
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 ([9L; 10L; 11L; 100L; 12L; 200L]) (4L) (30L)
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 ([1000000L; 200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 9L; 10L]) (8L) (110L)
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L)]) (5L) ((-385L))
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 ([10L; 20L; 30L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 110L]) (7L) (280L)
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 ([111L; 321L; 500L; 100L; 200L; 300L; 400L; 600L; 700L]) (3L) (0L)
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 800L]) (5L) (20L)
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 ([11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L]) (9L) (495L)
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L]) (10L) ((-495L))
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L]) (3L) (0L)
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 ([1000000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 800L]) (4L) (20L)
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 ([10L; 20L; 31L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 110L]) (7L) (281L)
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 ([1000000L; 200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 9L; 10L; 7L]) (8L) (110L)
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L]) (4L) (0L)
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 ([1000000L; 200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 9L; 33L; 10L]) (9L) (119L)
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 ([1000000L; 3L; 200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 9L; 10L; 7L]) (8L) (113L)
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 ([111L; 1111L; 22L; 222L; 333L; 445L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 ([(-99L); (-89L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L)]) (5L) ((-386L))
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 ([1000000L; 200L; 3L; 40L; 5000000L; 60L; 7L; 4999999L; 8000L; 9L; 10L; 7L]) (8L) (110L)
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 ([10L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L]) (3L) (10L)
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 ([111L; 1111L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (5L) (0L)
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 ([(-99L); (-89L); (-77L); (-55L); 900L; (-44L); (-33L); (-22L); (-11L)]) (5L) ((-320L))
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 111L]) (12L) (22L)
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (5L) (20L)
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 ([8000L; 1000000L; 200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 9L; 10L]) (8L) (110L)
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 ([10L; 200L; 300L; 400L; 600L; 700L; 800L; 900L; 1000L]) (3L) (10L)
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 ([111L; 1111L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 7000L]) (4L) (0L)
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 ([111L; 1111L; 22L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 ([10L; 200L; 300L; 400L; 700L; 800L; 900L; 200L; 1000L]) (3L) (10L)
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 ([3L; 200L; 3L; 40L; 5000000L; 7L; 8000L; 9L; 10L; 7L]) (8L) (62L)
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 ([10L; 20L; 31L; 40L; 50L; 60L; 70L; 1000000L; 80L; 90L; 100L; 110L]) (6L) (211L)
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 ([(-99L); (-88L); (-78L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L]) (10L) ((-496L))
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4039L; 5050L; 6000L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 ([(-99L); (-89L); (-77L); (-55L); 900L; (-44L); (-33L); (-22L); (-11L)]) (6L) ((-364L))
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 ([2L; 200L; 3L; 40L; 5000000L; 7L; 8000L; 9L; 10L; 7L]) (8L) (61L)
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 ([111L; 1111L; 22L; 222L; 333L; 445L; 555L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; (-55L); 8000L; 9000L; 555L]) (12L) (22L)
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (11L) (22L)
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 ([111L; 1111L; 22L; 222L; 333L; 445L; 555L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; (-78L); 5050L; 6000L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 200L]) (3L) (0L)
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 ([1000L; 20L; 101L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (5L) (20L)
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 ([1000000L; 200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 10L; 10L]) (8L) (110L)
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 ([1000L; 20L; 101L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 333L]) (6L) (20L)
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 ([1000L; 20L; 101L; 300L; 39999L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (5L) (20L)
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 ([1000000L; 20L; 5000000L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 800L]) (4L) (20L)
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 ([100L; 100L; 201L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 200L]) (3L) (0L)
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 ([111L; 1111L; 22L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L]) (11L) (22L)
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 1000L]) (4L) (0L)
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 111L]) (12L) (22L)
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 ([1000000L; 20L; 5000000L; 40000L; 100L; 500L; 9999L; 6000L; 70L; 801L]) (3L) (20L)
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 ([1000L; 20L; 101L; 300L; 39999L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (4L) (20L)
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 ([80L; 8L; 200L; 3L; 40L; 5000000L; 60L; 7L; 4999999L; 8000L; 9L; 10L; 7L]) (8L) (198L)
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4039L; 5050L; 6000L; 4039L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 ([1000000L; 200L; 2000L; 40L; 5000000L; 60L; 7L; 8000L; 9L; 10L]) (8L) (107L)
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 ([111L; 1111L; 22L; 222L; 0L; 555L; 666L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 7001L; 8000L; 9000L; 111L]) (12L) (22L)
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 ([(-99L); (-89L); (-77L); (-55L); 900L; (-44L); (-22L); (-11L)]) (7L) ((-386L))
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 ([(-99L); (-99L); (-89L); (-77L); (-55L); 900L; (-44L); (-33L); (-22L); (-11L)]) (5L) ((-419L))
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 1000L; 2000L; 3030L; 5050L; 6000L; 444L; 7000L; 8000L; 9000L; 111L]) (12L) (22L)
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 ([1000L; 20L; 300L; 40000L; 301L; 100L; 500L; 10000L; 6000L; 70L; 800L]) (5L) (20L)
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 ([111L; 1111L; 222L; 333L; 445L; 555L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; (-78L); 5050L; 6000L; 7000L; 8000L; 9000L]) (12L) (0L)
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 ([1000L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 800L]) (5L) (0L)
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 ([3L; 201L; 3L; 40L; 5000000L; 7L; 8000L; 9L; 10L; 7L]) (8L) (62L)
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 ([1000L; 20L; 300L; 40000L; 301L; 100L; 500L; 10000L; 6000L; 70L; 800L; 500L; 20L]) (4L) (20L)
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 ([1000L; 50L; 20L; 101L; 300L; 39999L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (4L) (70L)
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 ([1000L; 20L; 101L; 300L; 40000L; 100L; 500L; 10000L; 501L; 6000L; 70L; 40000L; 333L]) (6L) (20L)
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 ([(-100L); (-89L); (-77L); (-55L); 900L; (-44L); (-22L); (-11L)]) (7L) ((-287L))
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 ([1000000L; 200L; 3L; 40L; 60L; 7L; 4999999L; 8000L; 9L; 10L; 7L]) (8L) (110L)
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 ([1000L; 300L; 300L; 100L; 500L; 10000L; 6000L; 70L]) (5L) (0L)
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 ([10L; 20L; 31L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 111L]) (7L) (281L)
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 ([111L; 1111L; 22L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 ([10L; 901L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L]) (3L) (10L)
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 ([111L; 1111L; 22L; 222L; 333L; 555L; 666L; 777L; 888L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 111L]) (13L) (22L)
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 ([1000L; 20L; 300L; 40000L; 301L; 100L; 500L; 10000L; 6000L; 70L; 800L; 10000L]) (5L) (20L)
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 ([1000L; 20L; 101L; 300L; 39999L; 100L; 500L; 6000L; 40000L; 800L]) (4L) (20L)
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 ([10L; 20L; 31L; 40L; 50L; 60L; 71L; 1000000L; 80L; 90L; 100L; 110L]) (6L) (211L)
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 ([1000001L; 200L; 3L; 40L; 5000000L; 7L; 8000L; 9L; 10L]) (8L) (59L)
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 ([(-99L); (-88L); (-77L); (-55L); 900L; (-44L); (-22L); (-11L)]) (8L) ((-396L))
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 ([10L; 200L; 300L; 400L; 700L; 800L; 900L; 200L; 1000L]) (2L) (10L)
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 ([111L; 1111L; 22L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L; 8000L]) (12L) (22L)
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 ([(-99L); (-99L); (-89L); (-77L); (-55L); 900L; (-44L); (-33L); (-22L); (-11L)]) (6L) ((-419L))
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 1111L]) (12L) (22L)
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 ([100L; 100L; 201L; 99L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 200L]) (2L) (0L)
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 ([111L; 1111L; 22L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L; 444L; 1000L]) (10L) (22L)
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 ([200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L]) (3L) (0L)
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 ([1000L; 20L; 101L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 333L]) (7L) (20L)
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 ([1000L; 101L; 300L; 39999L; 100L; 500L; 6000L; 40000L; 800L; 20L]) (4L) (0L)
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 ([10L; 20L; 30L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 110L; 90L]) (7L) (280L)
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 ([111L; 1111L; 0L; 222L; 333L; 300L; 444L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L; 8000L]) (12L) (0L)
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 ([111L; 321L; 500L; 100L; 200L; 300L; 400L; 600L; 700L; 200L]) (3L) (0L)
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 ([1000L; 20L; 101L; 300L; 40000L; 100L; 500L; 500L; 10000L; 501L; 6000L; 70L; 40000L; 333L]) (6L) (20L)
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 ([200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 600L]) (3L) (0L)
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 ([111L; 1111L; 22L; 222L; 333L; 445L; 555L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; (-78L); 5050L; 7000L; 8000L; 9000L]) (13L) (22L)
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 ([1000000L; 20L; 5000000L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 800L]) (5L) (20L)
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 ([(-99L); (-99L); (-89L); 7001L; (-55L); 900L; (-44L); (-33L); (-22L); (-11L)]) (6L) ((-342L))
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 1000L; 2000L; 3030L; 5050L; 6000L; 444L; 7000L; 8000L; 9000L; 111L]) (11L) (22L)
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 ([111L; 1111L; 22L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 4040L]) (12L) (22L)
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 ([1000000L; 200L; 3L; 40L; 5000000L; 60L; 7L; 11L; 8001L; 8000L; 9L; 10L; 5000000L]) (8L) (121L)
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 ([10L; 20L; 31L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 111L]) (3L) (61L)
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 ([111L; 1111L; 22L; 333L; 444L; 555L; 71L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (12L) (93L)
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 ([1000000L; 200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 10L; 10L; 10L]) (8L) (110L)
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 ([(-99L); (-89L); (-77L); (-55L); 900L; (-44L); (-33L); (-22L); (-11L); (-99L)]) (6L) ((-364L))
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 ([111L; 1111L; 22L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 4040L]) (11L) (22L)
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 ([(-99L); (-88L); (-78L); (-66L); (-55L); (-44L); (-33L); 10000L; 600L; (-11L); 0L; 11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L]) (10L) ((-474L))
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 ([1000000L; 3L; 200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 9L; 10L; 7L]) (7L) (106L)
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 ([100L; 200L; 300L; 400L; 501L; 600L; 700L; 800L; 900L; 1000L; 200L]) (3L) (0L)
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 ([111L; 1111L; 22L; 55L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 1111L]) (12L) (77L)
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 ([1000000L; 20L; 300L; 40000L; 100L; 40001L; 500L; 10000L; 6000L; 70L; 800L]) (3L) (20L)
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 ([100L; 200L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 200L]) (3L) (0L)
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 ([1000L; 20L; 300L; 40000L; 100L; 500L; 100L; 6000L; 70L; 800L]) (6L) (20L)
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 ([1000L; 555L; 101L; 300L; (-89L); 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (4L) (0L)
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 ([20L; 200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 10L]) (8L) (130L)
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 ([111L; 1111L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 6000L; 7000L; 8000L; 9000L; 7000L]) (4L) (0L)
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 ([1000000L; 20L; 5000000L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 800L]) (6L) (20L)
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 ([(-99L); (-88L); (-78L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 44L; 4L; 55L; 66L; 77L; 88L; 99L]) (10L) ((-496L))
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 ([1000000L; 2L; 200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 9L; 10L; 7L]) (8L) (112L)
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 ([1000000L; 2L; 200L; 3L; 5000000L; 60L; 7L; 8000L; 9L; 10L; 7L]) (8L) (72L)
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 ([111L; 1111L; 22L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 4040L; 22L]) (12L) (22L)
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4039L; 5050L; 6000L; 4039L; 7000L; 8000L; 8999L]) (12L) (22L)
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 ([111L; 1111L; 22L; 222L; 333L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 5999L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 ([200L; 3L; 40L; 60L; 7L; 8000L; 9L; 10L; 7L]) (8L) (129L)
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 ([10L; 20L; 31L; 40L; 50L; 60L; 71L; 1000000L; 80L; 90L; 100L; 110L; 100L]) (6L) (211L)
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 ([200L; 3L; 40L; 60L; 7L; 9L; 10L; 7L]) (8L) (136L)
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 ([111L; 1111L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (13L) (0L)
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 ([(-99L); (-99L); (-89L); (-77L); (-55L); 900L; (-44L); (-33L); (-21L); (-22L); (-11L)]) (5L) ((-419L))
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 ([1000L; 300L; 300L; 100L; 100L; 500L; 10000L; 6000L; 70L]) (5L) (0L)
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 ([(-99L); (-99L); (-89L); (-77L); (-55L); 900L; (-44L); (-21L); (-22L); (-11L)]) (4L) ((-364L))
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 ([1000000L; 200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 9L; 7L; 10L; 7L; 3L]) (9L) (119L)
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 ([(-99L); (-89L); (-77L); (-55L); 900L; (-44L); (-21L); (-22L); (-11L)]) (4L) ((-320L))
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 ([111L; 1111L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 6000L; 7000L; 8000L; 9000L; 7000L; 111L]) (4L) (0L)
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 ([111L; 1111L; 22L; 222L; 333L; 444L; 111L; 555L; 666L; 777L; 888L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 111L]) (11L) (22L)
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 ([20L; 301L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (5L) (20L)
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 ([1000L; 20L; 101L; 300L; 39999L; 100L; 500L; 10000L; 6000L; 445L; 70L; 40000L; 800L; 445L]) (4L) (20L)
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 ([100L; 100L; 201L; 99L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 200L; 201L]) (2L) (0L)
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (6L) (20L)
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 ([111L; 1111L; 222L; 333L; 445L; 555L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; (-78L); 5050L; 6000L; 7000L; 8000L; 9000L]) (13L) (0L)
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 1000L; 100L]) (4L) (0L)
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 ([1000L; 20L; 300L; 40000L; 100L; 500L; 100L; 6000L; 70L; 800L; 40000L]) (6L) (20L)
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 ([111L; 1111L; 22L; 222L; 333L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 5999L; 7000L; 8000L; 9000L; 7000L]) (12L) (22L)
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 ([1000L; 20L; 300L; 6000L; 500L; 10000L; 6000L; 70L; 40000L; 799L]) (6L) (20L)
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 ([111L; 1111L; 22L; 222L; 334L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 111L]) (12L) (22L)
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 1000L; 2000L; 3030L; 5050L; 6000L; 444L; 6999L; 8000L; 9000L; 111L]) (12L) (22L)
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 ([1000L; 20L; 101L; 300L; 501L; 39999L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (5L) (20L)
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 1111L]) (11L) (22L)
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 ([111L; 1111L; 22L; 222L; 333L; 444L; 111L; 555L; 666L; 777L; 888L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 111L]) (10L) (22L)
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 ([1000001L; 200L; 3L; 40L; 5000000L; 7L; 8000L; 9L; 10L]) (9L) (69L)
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 ([1000001L; 200L; 3L; 40L; 5000000L; 40L; 8000L; 9L; 10L; 8000L]) (9L) (102L)
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 ([1000L; 20L; 101L; 300L; 40000L; 100L; 500L; 500L; 10000L; 501L; 6000L; 70L; 40000L; 333L; 333L]) (6L) (20L)
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 ([1000000L; 200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 10L; 10L]) (7L) (110L)
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 ([(-99L); (-89L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L)]) (5L) ((-353L))
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 ([1000L; 20L; 101L; 300L; 39999L; 100L; 5L; 6000L; 40000L; 800L]) (4L) (20L)
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 ([1000L; 20L; 101L; 300L; 40000L; 99L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (5L) (20L)
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 ([111L; 321L; 500L; 100L; 200L; 300L; 400L; 99L; 700L]) (3L) (0L)
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 ([111L; 1111L; 22L; 222L; 333L; 445L; 555L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; (-78L); 5050L; 7000L; 8000L; 9000L]) (13L) (22L)
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 ([111L; 1111L; 22L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 4040L]) (13L) (22L)
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 ([111L; 1111L; 22L; 222L; 333L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 5999L; 7000L; 8000L; 9000L; 7000L; 9000L]) (12L) (22L)
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 ([1000L; 555L; 101L; 300L; (-89L); 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (12L) ((-19L))
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 ([(-99L); (-99L); (-89L); 7001L; (-55L); (-44L); (-33L); (-22L); (-11L)]) (6L) ((-386L))
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 ([111L; 1111L; 22L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 110L; 3030L; 5050L; 6000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 ([1000L; 300L; 40000L; 9999L; 100L; 500L; 10000L; 6000L; 70L; 800L]) (5L) (0L)
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 ([111L; 1111L; 0L; 222L; 333L; 300L; 444L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L; 8000L]) (11L) (0L)
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 ([1000L; 300L; 300L; 100L; 500L; 10000L; 6000L; 70L; 300L]) (5L) (0L)
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 ([200L; 3L; 40L; 60L; 7L; 8000L; 9L; 10L; 7L]) (3L) (43L)
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 ([111L; 1111L; 22L; 222L; 0L; 555L; 666L; 888L; 1000L; 2000L; 3030L; 5050L; 6000L; 7001L; 8000L; 9000L; 111L]) (12L) (22L)
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 ([1000L; 20L; 4039L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (5L) (20L)
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 ([1000L; 20L; 101L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L; 101L]) (5L) (20L)
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 ([111L; 1111L; 22L; 222L; 333L; 555L; 666L; 777L; 888L; 800L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 111L]) (13L) (22L)
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 8999L; 666L; 777L; 888L; 999L; 1000L; 2000L; 201L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (13L) (22L)
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 ([100L; 200L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 101L; 200L]) (3L) (0L)
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 ([111L; 1111L; 22L; 7999L; 222L; 333L; 445L; 555L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; (-78L); 5050L; 6000L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 ([1000L; 20L; 300L; 20L; 6000L; 500L; 10000L; 6000L; 70L; 40000L; 799L]) (6L) (40L)
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 ([1000L; 555L; 101L; 300L; (-89L); 101L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (12L) ((-19L))
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 ([111L; 1111L; 22L; 222L; 333L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 5999L; 7000L; 8000L; 9000L]) (11L) (22L)
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 ([1000000L; 200L; 2L; 40L; 5000000L; 60L; 7L; 8000L; 10L; 10L]) (7L) (109L)
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 ([111L; 1111L; 22L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (13L) (22L)
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 ([10L; 20L; 31L; 40L; 50L; 60L; 70L; 1000000L; 80L; 90L; 110L]) (6L) (211L)
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 ([111L; 1111L; 22L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 112L; 1000L; 2000L; 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (11L) (22L)
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 ([1000L; 20L; 300L; 1000001L; 500L; 10000L; 6000L; 70L; 40000L; 799L]) (6L) (20L)
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 ([10L; 200L; 300L; 400L; 700L; 800L; 900L; 200L; 1000L; 900L]) (9L) (10L)
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 ([111L; 799L; 22L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L; 444L; 1000L]) (10L) (22L)
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 ([(-99L); (-89L); (-77L); (-55L); 112L; 900L; (-44L); (-33L); (-22L)]) (6L) ((-320L))
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 ([(-99L); (-88L); (-78L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 34L; 44L; 55L; 66L; 77L; 88L; 99L]) (10L) ((-496L))
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 ([1000000L; 3L; 200L; 3L; 40L; 5000000L; 60L; 7L; 6L; 8000L; 9L; 10L; 7L]) (7L) (106L)
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 ([1000000L; 200L; 12L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 9L; 7L; 10L; 7L; 3L]) (9L) (122L)
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 88L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L]) (12L) (110L)
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 ([(-99L); (-88L); (-78L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 44L; 4L; 66L; 77L; 88L; 99L]) (10L) ((-496L))
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 ([1000L; 20L; 300L; 20L; 6000L; 500L; 10000L; 6000L; 70L; 40000L; 799L]) (5L) (40L)
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 ([(-99L); (-89L); (-77L); (-55L); 900L; (-44L); (-22L); (-11L)]) (4L) ((-320L))
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 ([11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L]) (8L) (396L)
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 ([111L; 1111L; 22L; 222L; 333L; 444L; 111L; 555L; 666L; 777L; 888L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 111L]) (12L) (22L)
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 ([111L; 1111L; 22L; 112L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 ([20L; 71L; 301L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L; 100L]) (5L) (91L)
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 ([10L; 20L; 31L; 40L; 50L; 60L; 70L; 1000000L; 80L; 90L; 100L; 110L; 1000000L]) (6L) (211L)
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 ([1000L; 20L; 101L; 300L; 34L; 100L; 500L; 10000L; 6000L; 70L; (-100L); 40000L; 800L]) (5L) (54L)
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 ([100L; 200L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L]) (4L) (0L)
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 ([1000L; 20L; 101L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (6L) (20L)
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 ([1000L; 20L; 101L; 300L; 39999L; 100L; 5L; 6000L; 40000L; 800L; 20L]) (4L) (20L)
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 ([3L; 201L; 3L; 40L; 5000000L; 7L; 8000L; 9L; 10L; 7L]) (7L) (53L)
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 ([1000000L; 3L; 200L; 3L; 40L; 5000000L; 39L; 60L; 7L; 6L; 8000L; 9L; 10L; 7L]) (4L) (6L)
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 ([1000L; 20L; 300L; 40000L; 301L; 100L; 500L; 10000L; 6000L; 70L; 800L; 10000L]) (2L) (20L)
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 ([200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 600L]) (4L) (0L)
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 ([1000000L; 3L; 200L; 3L; 40L; 5000000L; 39L; 60L; 7L; 6L; 8000L; 9L; 10L; 39L; 7L]) (4L) (6L)
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 ([111L; 1111L; 22L; 222L; 333L; 444L; 111L; 555L; 666L; 777L; 888L; 1000L; 2000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 111L]) (12L) (22L)
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 ([(-99L); (-88L); (-78L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 34L; 44L; 55L; 66L; 77L; 88L; 99L]) (9L) ((-496L))
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 ([1000L; 20L; 300L; 40000L; 301L; 100L; 500L; 10000L; 6000L; 70L; 800L; 10000L]) (6L) (20L)
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 ([(-99L); (-88L); (-78L); (-66L); (-55L); (-44L); (-33L); 10000L; 600L; (-11L); 0L; 11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L; 300L; (-88L)]) (10L) ((-474L))
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 ([111L; 1111L; 22L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 110L; 5050L; 6000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 ([1000000L; 200L; 222L; 3L; 40L; 5000000L; 60L; 7L; 11L; 8001L; 8000L; 9L; 10L; 5000000L]) (8L) (110L)
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 ([1000000L; 3L; 200L; 3L; 5000000L; 39L; 60L; 7L; 6L; 8000L; 9L; 10L; 39L; 5000000L]) (4L) (6L)
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 88L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L]) (13L) (110L)
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 ([111L; 1111L; 22L; 222L; 333L; 444L; 111L; 555L; 666L; 777L; 888L; 1000L; 2000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 111L; 333L]) (12L) (22L)
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 ([111L; 1111L; 22L; 333L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 4040L]) (12L) (22L)
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (11L) (22L)
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 ([(-99L); (-88L); (-78L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 44L; 4L; 66L; 77L; 88L; 99L]) (11L) ((-485L))
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 1111L]) (11L) (22L)
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 ([3L; 200L; 3L; 5000000L; 7L; 8000L; 9L; 10L; 7L]) (8L) (32L)
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 ([111L; 1111L; 22L; 333L; 444L; 2000L; 555L; 666L; 777L; 888L; 667L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (13L) (22L)
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 ([2L; 9999L; 200L; 3L; 40L; 5000000L; 7L; 8000L; 9L; 10L; 7L; 7L]) (8L) (52L)
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 ([200L; 3L; 40L; 60L; 7L; 8000L; 9L; 10L; 7L]) (9L) (136L)
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 ([1000000L; 20L; 5000000L; 40000L; 100L; 500L; 9999L; 7000L; 6000L; 70L; 801L]) (3L) (20L)
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 ([10L; 20L; 30L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 110L; 90L; 90L]) (7L) (280L)
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 ([1000L; 20L; 101L; 300L; 39999L; 1111L; 100L; 500L; 10000L; 6000L; 445L; 70L; 40000L; 800L; 445L]) (3L) (20L)
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 ([1000000L; 200L; 2000L; 40L; 5000000L; 60L; 7L; 8000L; 9L; 10L]) (9L) (116L)
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 ([111L; 1111L; 22L; 222L; 333L; 444L; 111L; 555L; 666L; 777L; 888L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 111L]) (13L) (22L)
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 ([111L; 1111L; 6999L; 22L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 8999L; 666L; 777L; 888L; 999L; 1000L; 2000L; 202L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (13L) (22L)
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 66L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (11L) (22L)
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 ([1000L; 300L; 40000L; 9999L; 100L; 500L; 10000L; 6000L; 70L; 800L; 10000L]) (5L) (0L)
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 ([111L; 1111L; 22L; 222L; 333L; 445L; 555L; 888L; 10000L; 999L; 1000L; 2000L; 8000L; 4040L; (-78L); 5050L; 7000L; 8000L; 9000L]) (13L) (22L)
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 ([111L; 1111L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 7000L]) (5L) (0L)
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 ([(-99L); (-99L); (-89L); (-78L); (-55L); 900L; (-44L); (-22L); (-22L); (-11L)]) (4L) ((-365L))
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 ([1000L; 20L; 300L; 40000L; 301L; 100L; 500L; 10000L; 6000L; 666L; 800L]) (5L) (20L)
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 ([1000001L; 200L; 3L; 40L; 5000000L; 7L; 8000L; 9L]) (8L) (59L)
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 ([(-99L); (-88L); (-78L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 22L; 33L; 44L; 4L; 66L; 77L; 88L; 99L]) (11L) ((-474L))
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 ([1000L; 6000L; 19L; 300L; 40000L; 100L; 500L; 6000L; 70L; 800L]) (7L) (19L)
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 ([9L; 20L; 31L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 111L; 40L]) (7L) (280L)
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 ([(-99L); (-89L); (-77L); (-55L); 900L; (-44L); (-33L); (-22L); (-11L); (-99L)]) (7L) ((-397L))
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 ([100L; 200L; 400L; 500L; 599L; 600L; 700L; 800L; 900L; 1000L; 101L; 200L]) (3L) (0L)
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 ([1000000L; 2L; 200L; 3L; 5000000L; 10L; 60L; 7L; 8000L; 9L; 10L; 7L]) (8L) (82L)
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 ([111L; 1111L; 22L; 7L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 23L; 6000L; 7000L; 8000L; 9000L]) (13L) (29L)
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 ([111L; 1111L; 0L; 222L; 333L; 301L; 444L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L; 8000L]) (10L) (0L)
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 ([200L; 3L; 40L; 60L; 999L; 7L; 8000L; 9L; 10L; 7L]) (9L) (129L)
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 ([111L; 1111L; 22L; 222L; 333L; 445L; 555L; 888L; 10000L; 23L; 999L; 1000L; 2000L; 8000L; 4040L; (-78L); 5050L; 7000L; 8000L; 9000L]) (13L) (45L)
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 ([9L; 7L; 31L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 111L; 40L]) (7L) (267L)
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 ([111L; 444L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 ([(-99L); (-89L); (-77L); (-55L); (-44L); (-21L); (-22L); (-11L)]) (4L) ((-320L))
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 ([1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; (-55L); 8000L; 9000L; 555L]) (12L) (22L)
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 ([200L; 3L; 40L; 60L; 7L; 8000L; 9L; 8L; 10L; 7L]) (4L) (103L)
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 ([41L; 1000000L; 3L; 200L; 3L; 40L; 5000000L; 39L; 60L; 7L; 6L; 8000L; 9L; 10L; 7L]) (4L) (44L)
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L; 1111L]) (12L) (22L)
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 1000L]) (9L) (0L)
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 ([1000L; 300L; 40000L; 9999L; 100L; 500L; 10000L; 6000L; 70L; 800L; 70L]) (5L) (0L)
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 ([10L; 20L; 31L; 50L; 60L; 70L; 1000000L; 80L; 90L; 100L; 110L; 1000000L]) (5L) (171L)
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 ([90L; 1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 800L]) (5L) (110L)
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 ([1000L; 20L; 300L; 20L; 6000L; 500L; 10000L; 6000L; 70L; 40000L; 799L; 799L]) (5L) (40L)
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 ([10L; 901L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L]) (4L) (10L)
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 ([1000L; 20L; 300L; 40000L; 301L; 100L; 500L; 10000L; 6000L; 70L; 800L; 10000L]) (3L) (20L)
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 ([1000L; 555L; 101L; 300L; (-89L); 100L; 500L; 10000L; 6000L; 70L; (-89L); 800L]) (12L) ((-108L))
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 ([10L; 20L; 30L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 110L; 90L; 90L; 30L]) (7L) (280L)
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 55L; 1000L; 200L]) (3L) (0L)
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 ([111L; 1111L; 22L; 222L; 333L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 5999L; 7000L; 555L; 8000L; 9000L]) (11L) (22L)
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 ([111L; 1111L; 222L; 333L; 444L; 555L; 666L; 777L; 887L; 999L; 1000L; 2000L; 8000L; 4040L; 6000L; 7000L; 8000L; 9000L; 7000L; 111L]) (4L) (0L)
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 ([1000L; 300L; 300L; 100L; 500L; 10000L; 6000L; 70L]) (4L) (0L)
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 ([(-99L); (-88L); (-78L); (-66L); (-55L); (-44L); (-33L); 333L; (-11L); 0L; 22L; 33L; 44L; 4L; 66L; 77L; 88L; 99L]) (11L) ((-452L))
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 ([1000L; 20L; 300L; 20L; 6000L; 500L; 10000L; 6000L; 40000L]) (6L) (40L)
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 ([100L; 100L; 201L; 300L; 400L; 500L; 600L; 700L; 900L; 1000L; 200L]) (3L) (0L)
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 55L; 1000L; 200L]) (2L) (0L)
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 ([1000L; 20L; 101L; 300L; 40000L; 100L; 500L; 500L; 10000L; 501L; 6000L; 70L; 40000L; 333L; 333L]) (5L) (20L)
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 ([111L; 1111L; 22L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 39999L; 888L; 999L; 1000L; 2000L; 110L; 3030L; 5050L; 6000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 ([1000L; 20L; 300L; 40000L; 301L; 100L; 500L; 10000L; 6000L; 70L; 800L; 500L; 20L]) (5L) (20L)
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 ([111L; 1111L; 22L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L; 444L; 1000L; 999L]) (10L) (22L)
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 ([(-99L); (-88L); (-78L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 44L; 4L; 66L; 77L; 88L; 99L; 99L]) (10L) ((-496L))
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 ([1000L; 8L; 20L; 300L; 40000L; 301L; 100L; 500L; 10000L; 6000L; 70L; 800L; 10000L; 10000L]) (3L) (28L)
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 ([1000L; 555L; 9999L; 101L; 300L; (-89L); 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (12L) ((-19L))
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 ([1000000L; 2L; 200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 9L; 10L; 7L]) (7L) (105L)
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 ([(-99L); (-89L); (-77L); (-55L); 222L; 900L; (-44L); (-33L); (-22L); (-11L)]) (6L) ((-320L))
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 ([1000000L; 200L; 2L; 7999L; 40L; 5000000L; 60L; 7L; 8000L; 10L; 10L]) (7L) (102L)
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 ([111L; 799L; 22L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L; 444L; 1000L; 2000L; 2000L]) (10L) (22L)
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 ([1000000L; 20L; 5000000L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 800L; 70L]) (6L) (20L)
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 ([111L; 321L; 500L; 101L; 200L; 300L; 400L; 600L; 700L]) (3L) (0L)
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 ([111L; 1111L; 22L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L; 444L; 1000L; 999L]) (9L) (22L)
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 ([111L; 1111L; 22L; 112L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L; 2000L]) (12L) (22L)
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 ([(-99L); (-89L); (-77L); (-66L); (-55L); (-44L); (-10L); (-33L); (-22L); (-11L); (-11L)]) (5L) ((-386L))
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 ([1000000L; 200L; 2000L; 40L; 5000000L; 60L; 7L; 8000L; 9L; 10L; 9L]) (8L) (107L)
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 ([111L; 1111L; 22L; 222L; 333L; 445L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 777L]) (12L) (22L)
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 ([111L; 1111L; 22L; 222L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L; 1111L]) (12L) (22L)
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 ([1000L; 300L; 40000L; 9999L; 100L; 500L; 10000L; 6000L; 70L; 800L; 70L]) (4L) (0L)
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 ([1000001L; 200L; 3L; 39L; 5000000L; 40L; 8000L; 9L; 10L; 8000L]) (9L) (101L)
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 ([1000000L; 3L; 200L; 3L; 5000000L; 60L; 7L; 8000L; 9L; 10L; 7L]) (8L) (73L)
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4039L; 5050L; 6000L; 4039L; 7000L; 8000L; 8999L; 8999L]) (12L) (22L)
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 ([200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 600L]) (2L) (0L)
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 ([1000L; 20L; 300L; 500L; 10000L; 6000L; 70L; 40000L; 799L; 40000L]) (6L) (20L)
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 ([3L; 200L; 3L; 40L; 5000000L; 7L; 8000L; 12L; 10L; 7L; 3L]) (8L) (65L)
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 ([1000000L; 200L; 2000L; 40L; 5000000L; 60L; 7L; 8000L; 9L]) (8L) (107L)
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 ([1000000L; 200L; 2000L; 41L; 5000000L; 60L; 8000L; 9L; 10L]) (8L) (110L)
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 ([10L; 200L; 300L; 400L; 700L; 800L; 900L; 200L; 1000L; 900L]) (8L) (10L)
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 ([3L; 40L; 60L; 7L; 8000L; 9L; 8L; 10L; 7L]) (4L) (110L)
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 ([1000L; 300L; 40000L; 9999L; 100L; 500L; 10000L; 9999L; 6000L; 70L; 800L; 70L]) (3L) (0L)
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 ([1000L; 300L; 40000L; 202L; 100L; 500L; 10000L; 9999L; 6000L; 70L; 800L; 70L]) (3L) (0L)
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 ([1000L; 8L; 20L; 300L; 40000L; 301L; 100L; 500L; 10000L; 6000L; 70L; 800L; 10000L; 10000L; 70L]) (3L) (28L)
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 66L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 6000L]) (11L) (22L)
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 ([1000L; 8L; 20L; (-66L); 40000L; 301L; 100L; 500L; 10000L; 6000L; 70L; 800L; 10000L; 10000L]) (3L) (28L)
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 ([111L; 4999999L; 321L; 500L; 101L; 200L; 300L; 400L; 600L; 700L]) (3L) (0L)
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 ([111L; 1111L; 22L; 222L; 333L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 5999L; 7000L; 8000L; 9000L; 7000L]) (11L) (22L)
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 1000L; 2000L; 3030L; 5050L; 6000L; 444L; 6999L; 8000L; 9000L; 111L; 8000L]) (12L) (22L)
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 ([20L; 301L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (3L) (20L)
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 ([1000000L; 20L; 5000000L; 40000L; 100L; 500L; 9999L; 7000L; 6000L; 70L; 801L]) (2L) (20L)
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 ([111L; 321L; 500L; 101L; 200L; 400L; 600L; 700L]) (3L) (0L)
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 ([299L; 1000L; 101L; 300L; 39999L; 100L; 500L; 6000L; 40000L; 800L; 20L; 500L]) (4L) (0L)
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 ([1000000L; 2L; 200L; 3L; 5000000L; 60L; 7L; 8000L; 9L; 10L; 5000000L; 10L]) (9L) (81L)
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 ([111L; 1111L; 22L; 333L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 8L; 5050L; 6000L; 7000L; 8000L; 4040L]) (12L) (22L)
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 ([1000000L; 200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 10L; 10L; 1000000L; 1000000L]) (8L) (110L)
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 ([4L; 201L; 3L; 40L; 5000000L; 7L; 8000L; 9L; 10L; 7L]) (8L) (63L)
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 ([(-99L); (-88L); (-78L); (-66L); (-55L); (-44L); (-33L); 10000L; 600L; (-11L); 0L; 11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L; (-33L)]) (10L) ((-474L))
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 ([111L; 1111L; 22L; 222L; 333L; 555L; 666L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 7000L; 8000L; 9000L]) (13L) (22L)
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 ([(-99L); (-99L); (-89L); (-77L); (-55L); 900L; (-44L); (-33L); (-21L); (-22L)]) (5L) ((-419L))
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 ([(-99L); (-99L); (-89L); 7001L; (-55L); (-44L); 7001L; (-33L); (-22L); (-11L)]) (6L) ((-386L))
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 ([20L; 100L; 301L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (6L) (20L)
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 ([111L; 444L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L; 6000L]) (12L) (22L)
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 ([111L; 1111L; 22L; 222L; 333L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 5999L; 41L; 8000L; 9000L; 4040L]) (13L) (22L)
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 ([111L; 1111L; 22L; 333L; 444L; 555L; 71L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 666L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (12L) (93L)
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 ([1000L; 20L; 299L; 20L; 6000L; 500L; 10000L; 6000L; 40000L]) (6L) (40L)
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 ([1000000L; 200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 10L; 10L]) (9L) (120L)
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 8000L]) (13L) (22L)
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 ([11L; 22L; 4L; 44L; 55L; 66L; 77L; 88L; 99L]) (8L) (367L)
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 ([(-99L); (-99L); (-89L); (-78L); (-55L); 900L; (-44L); (-22L); (-22L); (-11L); (-89L)]) (4L) ((-365L))
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 ([1000000L; 200L; 2000L; 41L; 5000000L; 8000L; 9L; 10L]) (7L) (50L)
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 ([20L; 200L; 3L; 40L; 5000000L; 667L; 7L; 6L; 8000L; 10L]) (8L) (76L)
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 ([111L; 1111L; 22L; 900L; 222L; 333L; 445L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 ([1000L; 300L; 300L; 100L; 500L; 10000L; 6001L; 70L]) (5L) (0L)
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 ([11L; 22L; 33L; 44L; 55L; 66L; 88L; 1000L; 99L]) (8L) (319L)
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 ([100L; 200L; 300L; 500L; 600L; 700L; 800L; 900L; 1000L; 1000L]) (9L) (0L)
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 4040L; 6000L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 ([111L; 1111L; 22L; 7L; 444L; 555L; 666L; 777L; 888L; 5050L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 23L; 6000L; 7000L; 8000L; 9000L]) (13L) (29L)
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 ([111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 66L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (11L) (22L)
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 ([1000L; 20L; 40000L; 301L; 100L; 500L; 10000L; 6000L; 70L; 800L; 10000L]) (5L) (20L)
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 88L; 777L; 888L; 999L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L]) (12L) (110L)
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 66L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 ([200L; 3L; 40L; 60L; 999L; 7L; 8000L; 9L; 10L; 7L; 7L]) (9L) (129L)
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 ([100L; 200L; 300L; 500L; 600L; 700L; 799L; 800L; 900L; 1000L]) (4L) (0L)
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 ([111L; 1111L; 22L; 223L; 333L; 555L; 666L; 777L; 888L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 111L]) (12L) (22L)
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 8000L]) (14L) (22L)
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 ([1000000L; 200L; 90L; 40L; 5000000L; 60L; 7L; 8000L; 10L; 10L]) (7L) (197L)
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 ([1000000L; 20L; 5000000L; 40000L; 100L; 500L; 9999L; 6000L; 70L; 801L]) (2L) (20L)
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 ([111L; 1111L; 6999L; 22L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 1999L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (9L) (22L)
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 ([111L; 1111L; 22L; 7L; 444L; 555L; 666L; 777L; 888L; 5050L; 999L; 1000L; 2000L; 8000L; 4039L; 5050L; 23L; 1000000L; 7000L; 8000L; 9000L]) (13L) (29L)
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 ([99L; 1000000L; 20L; 5000000L; 40000L; 100L; 500L; 9999L; 6000L; 70L; 801L]) (2L) (99L)
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 ([1000L; 20L; 300L; 40000L; 301L; 100L; 500L; 10000L; 6000L; 70L; 800L; 500L; 20L]) (6L) (20L)
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 ([1000L; 20L; 300L; 20L; 6000L; 500L; 10000L; 6000L; 70L; 40000L; 799L; 799L]) (4L) (40L)
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 ([111L; 1111L; 22L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 3030L; 4040L]) (13L) (22L)
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 ([111L; 1111L; 22L; 222L; 77L; 444L; 111L; 555L; 666L; 777L; 888L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 111L]) (13L) (99L)
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 ([1000001L; 3L; 40L; 5000000L; 1000002L; 40L; 8000L; 9L; 10L; 8000L]) (9L) (102L)
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 ([999L; 20L; 300L; 6000L; 500L; 10000L; 6000L; 70L; 40000L; 799L]) (7L) (20L)
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 ([10L; 20L; 31L; 40L; 50L; 71L; 1000000L; 80L; 90L; 100L; 110L]) (6L) (222L)
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 8999L; 666L; 777L; 888L; 999L; 1000L; 2000L; 201L; 4040L; 5050L; 5999L; 7000L; 8000L; 9000L]) (13L) (22L)
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 ([111L; 1111L; 22L; 222L; 333L; 444L; 554L; 8999L; 666L; 777L; 888L; 999L; 1000L; 2000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (13L) (22L)
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 ([100L; 1000L; 300L; 40000L; 9999L; 100L; 500L; 10000L; 6000L; 70L; 800L; 70L]) (4L) (0L)
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 ([111L; 1111L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; (-55L); 8000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 7000L]) (5L) (0L)
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 ([71L; 20L; 101L; 300L; 39999L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (5L) (91L)
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 ([200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 600L; 600L]) (4L) (0L)
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 ([1000L; 300L; 300L; 100L; 500L; 10000L; 6000L; 70L; 300L]) (4L) (0L)
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 ([1000L; 20L; 300L; 40000L; 301L; 100L; 500L; 10000L; 6000L; 70L; 800L; 10000L; 10000L]) (3L) (20L)
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 111L]) (13L) (22L)
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 ([111L; 1111L; 22L; 7L; 444L; 555L; 666L; 777L; 888L; 5050L; 1000L; 2000L; 8000L; 4039L; 5050L; 23L; 1000000L; 7000L; 8000L; 9000L]) (13L) (29L)
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 ([2000L; 111L; 1111L; 22L; 222L; 0L; 555L; 666L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 7001L; 8000L; 9000L; 111L]) (13L) (22L)
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 ([111L; 1111L; 22L; 222L; 333L; 444L; 554L; 8999L; 666L; 777L; 888L; 999L; 1000L; 2000L; 4040L; 5050L; 6000L; 7000L; 9000L]) (13L) (22L)
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 ([1000001L; 200L; 3L; 40L; 5000001L; 5000000L; 7L; 8000L; 9L]) (8L) (50L)
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 ([80L; 8L; 200L; 3L; 40L; 5000000L; 7L; 4999999L; 8000L; 9L; 10L; 7L]) (8L) (138L)
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 ([111L; 1111L; 22L; 222L; 333L; 555L; 666L; 777L; 888L; 999L; 1000L; 334L; 3030L; 4040L; 5050L; 5999L; 41L; 8000L; 9000L; 4040L]) (13L) (22L)
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 ([200L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 101L; 200L]) (3L) (0L)
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 ([111L; 1112L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 ([1000L; 555L; 14L; 101L; 300L; (-89L); 100L; 500L; 10000L; 6000L; 70L; (-89L); 800L]) (2L) (0L)
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 ([1000000L; 200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 10L; 10L; 60L]) (6L) (103L)
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 ([1000L; 20L; 101L; 300L; 40000L; 100L; 10000L; 6000L; 70L; 40000L; 800L]) (5L) (20L)
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 ([1000L; 300L; 40000L; 9999L; 100L; 500L; 10000L; 6000L; 70L; 800L]) (4L) (0L)
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 ([90L; 1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 7000L; 800L]) (5L) (110L)
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 ([20L; 101L; 300L; 39999L; 100L; 5L; 6000L; 40000L; 800L; 20L]) (4L) (20L)
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 ([1000L; 20L; 101L; 300L; 9000L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 333L]) (7L) (20L)
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 ([1000L; 8L; 20L; (-66L); 40000L; 301L; 100L; 500L; 10000L; 6000L; 70L; 10000L; 10000L]) (3L) (28L)
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 ([1000L; 20L; 101L; 300L; 39999L; 19L; 100L; 5L; 6000L; 40000L; 800L; 20L]) (4L) (20L)
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 ([1000L; 20L; 101L; 300L; 40000L; 500L; 10000L; 6000L; 70L; 40000L; 333L]) (7L) (20L)
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 1000L; 2000L; 3030L; 5050L; 6000L; 444L; 6999L; 8000L; 9000L; 8000L; 444L]) (11L) (22L)
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 ([1000000L; 200L; 3L; 40L; 5000000L; 60L; (-89L); 7L; 8000L; 10L; 10L; 1000000L; 1000000L]) (8L) (21L)
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 ([901L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L]) (3L) (0L)
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 ([100L; 200L; 300L; 400L; 501L; 600L; 700L; 800L; 900L; 1000L; 1000L]) (4L) (0L)
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 44L; 5L; 55L; 66L; 77L; 88L; 99L]) (10L) ((-495L))
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 ([111L; 1111L; 6999L; 22L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 2000L; 8000L; 1999L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (8L) (22L)
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 ([111L; 1111L; 22L; 55L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L; 1111L]) (13L) (77L)
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 ([20L; 31L; 40L; 50L; 71L; 1000000L; 80L; 90L; 100L; 110L; 10L]) (6L) (212L)
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 ([111L; 1111L; 0L; 222L; 333L; 300L; 444L; 666L; 776L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L; 8000L]) (12L) (0L)
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 ([3L; 200L; 3L; 40L; 5000000L; 39L; 60L; 7L; 6L; 8000L; 9L; 10L; 7L]) (4L) (46L)
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 1000L; 2000L; 3030L; 5050L; 6000L; 444L; 7000L; 8000L; 9000L; 111L]) (13L) (22L)
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 ([1000L; 20L; 5000000L; 101L; 300L; 40000L; 500L; 10000L; 6000L; 70L; 40000L; 333L]) (7L) (20L)
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 ([5000001L; 1000L; 20L; 5000000L; 101L; 300L; 40000L; 500L; 10000L; 6000L; 70L; 40000L; 333L; 20L]) (6L) (20L)
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 ([20L; 71L; 301L; 40000L; 100L; 69L; 500L; 10000L; 6000L; 70L; 40000L; 800L; 100L]) (5L) (91L)
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 ([111L; 1111L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 6000L; 7000L; 8000L; 9000L; 7000L]) (5L) (0L)
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 ([3L; 200L; 3L; 40L; 5000000L; 39L; 60L; 7L; 6L; 8000L; 9L; 10L; 7L]) (5L) (46L)
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 ([3L; 200L; 3L; 40L; 5000000L; 7L; 444L; 8000L; 9L; 7L]) (8L) (53L)
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 ([1000000L; 111L; 200L; 3L; 40L; 60L; 7L; 8000L; 9L; 10L; 7L; 3L]) (8L) (110L)
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 ([11L; 22L; 4L; 44L; 55L; 66L; 77L; 88L; 887L; 99L]) (8L) (367L)
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 ([1000000L; 3L; 200L; 3L; 5000000L; 60L; 7L; 8000L; 8L; 10L; 7L; 200L]) (8L) (73L)
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 ([1000000L; 20L; 40000L; 100L; 500L; 9999L; 6000L; 70L; 801L]) (2L) (20L)
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 ([1000000L; 20L; 5000000L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 800L; 70L]) (4L) (20L)
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 ([111L; 1111L; 22L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 888L; 6999L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L]) (11L) (22L)
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 ([111L; 1111L; 22L; 333L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 8L; 5050L; 6000L; 7000L; 8000L; 4040L]) (11L) (22L)
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 ([99L; 1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 7000L; 800L; 300L]) (5L) (119L)
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 ([111L; 1111L; 222L; 333L; 321L; 444L; 555L; 666L; 777L; 887L; 999L; 1000L; 2000L; 8000L; 4040L; 6000L; 7000L; 8000L; 9000L; 7000L; 111L]) (4L) (0L)
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 ([1000000L; 20L; 301L; 5000000L; 40000L; 100L; 500L; 6000L; 70L; 800L; 70L]) (4L) (20L)
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 ([1000L; 300L; 300L; 100L; 299L; 500L; 10000L; 6000L; 70L]) (4L) (0L)
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 ([1000000L; 200L; 3L; 40L; 5000000L; 60L; 7L; 4999999L; 9L; 10L; 7L]) (8L) (110L)
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 ([99L; 2L; 1000000L; 5000000L; 40000L; 100L; 500L; 9999L; 6000L; 70L; 801L]) (2L) (101L)
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 ([901L; 200L; 300L; 400L; 500L; 555L; 700L; 800L; 900L; 1000L]) (3L) (0L)
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 ([1000L; 20L; 101L; 300L; 40000L; 500L; 10000L; 6000L; 70L; 40000L; 333L; 40000L]) (7L) (20L)
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 1000L; 1000L]) (9L) (0L)
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 ([1000000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 300L; 70L; 800L]) (4L) (20L)
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 ([10L; 200L; 400L; 700L; 800L; 900L; 200L; 1000L]) (2L) (10L)
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 ([100L; 200L; 400L; 500L; 599L; 600L; 700L; 800L; 900L; 1000L; 101L; 200L; 400L]) (3L) (0L)
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 ([(-99L); (-99L); (-89L); (-77L); 900L; (-44L); (-33L); (-21L); (-22L)]) (5L) ((-364L))
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 ([1000000L; 200L; 12L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 8L; 7L; 10L; 7L; 3L]) (9L) (122L)
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 ([111L; 1111L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; (-33L); 1000L; 2000L; 8000L; 4040L; 6000L; 7000L; 8000L; 9000L; 7000L]) (5L) (0L)
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 ([10L; 200L; 300L; 400L; 700L; 800L; 900L; 1000L; 900L]) (9L) (10L)
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 ([111L; 1111L; 33L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L]) (12L) (55L)
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); (-1L); 11L; 22L; 33L; 44L; 5L; 55L; 66L; 77L; 88L; 99L]) (10L) ((-496L))
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 ([1000L; 20L; 101L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 39999L; 800L; 101L]) (5L) (20L)
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 ([111L; 1111L; 22L; 222L; 300L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 ([(-99L); (-99L); (-89L); (-78L); (-55L); 900L; (-44L); (-22L); (-22L); (-11L); (-89L)]) (5L) ((-420L))
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 ([1000L; 20L; 300L; 40000L; 301L; 100L; 500L; 10000L; 6000L; (-1L); 800L; 500L; 20L]) (5L) (20L)
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 ([202L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 88L; 777L; 888L; 999L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L]) (12L) (110L)
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 ([1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; (-55L); 8000L; 9000L; 555L]) (13L) (22L)
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 ([1000L; 20L; 101L; 300L; 39999L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 800L]) (3L) (20L)
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 ([111L; 1111L; 22L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 110L; 3030L; 5050L; 6000L; 8000L; 9000L; 222L]) (12L) (22L)
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 ([3L; 201L; 3L; 40L; 5000000L; 7L; 8000L; 9L; 11L; 7L]) (8L) (62L)
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L]) (13L) (22L)
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 ([1000L; 300L; 40000L; 9999L; 100L; 500L; 10000L; 6000L; 70L; 800L; 9999L]) (4L) (0L)
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 ([1000L; 20L; 300L; 20L; 6000L; 500L; 10000L; 6000L; (-22L)]) (6L) (40L)
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 ([111L; 799L; 22L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L; 444L; 1000L]) (9L) (22L)
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 ([1000000L; 200L; 90L; 40L; 5000000L; 60L; 7L; 10L; 8000L; 10L; 10L]) (7L) (197L)
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 ([(-99L); (-99L); (-89L); (-77L); (-56L); 900L; (-44L); (-33L); (-21L); (-22L); (-11L)]) (5L) ((-420L))
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 ([1000L; 300L; 40000L; 9999L; 100L; 500L; 10000L; 6000L; 70L; 800L; 9999L]) (5L) (0L)
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 ([1000L; 20L; 300L; 40000L; 301L; 100L; 500L; 10000L; 6000L; (-1L); 800L; 500L; 20L; 800L]) (5L) (20L)
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 ([111L; 1111L; 22L; 222L; 0L; 555L; 666L; 888L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L; 111L]) (11L) (22L)
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 ([1000000L; 200L; 2000L; 41L; 5000000L; 60L; 8000L; 4999999L; 9L; 10L]) (8L) (101L)
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 ([1000L; 20L; 101L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 299L; 70L; 40000L; 800L]) (6L) (20L)
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 ([201L; (-88L); (-78L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 34L; 44L; 55L; 66L; 77L; 88L; 99L]) (9L) ((-397L))
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; (-1L); 800L; 500L; 20L]) (5L) (20L)
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 ([1000L; 20L; 300L; 40000L; 301L; 100L; 500L; 10000L; 6000L; 70L; 800L; 10000L; 10000L; 6000L]) (3L) (20L)
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 ([111L; 1111L; 22L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 12L; 8000L; 9000L; 8000L]) (12L) (22L)
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 ([111L; 1111L; 22L; 7L; 444L; 555L; 80L; 777L; 888L; 5050L; 1000L; 2000L; 8000L; 4039L; 5050L; 23L; 1000000L; 7000L; 8000L; 9000L]) (13L) (109L)
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 ([1000000L; 200L; 3L; 40L; 5000000L; 112L; 7L; 8000L; 10L; 10L]) (7L) (50L)
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 40000L; 333L]) (6L) (20L)
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 ([111L; 1111L; 22L; 333L; 444L; 555L; 666L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 7000L; 8000L; 3030L; 4040L; 3030L]) (13L) (22L)
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 ([3L; 200L; 3L; 40L; 39L; 60L; 7L; 6L; 8000L; 9L; 10L; 7L]) (5L) (85L)
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 ([111L; 1111L; 222L; 333L; 444L; 555L; 776L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 6000L; 7000L; 8000L; 9000L; 7000L; 111L; 6000L]) (4L) (0L)
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 ([1000L; 300L; 40000L; 100L; 13L; 500L; 10000L; 6000L; 70L; 800L]) (5L) (13L)
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 ([10L; 901L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 800L]) (4L) (10L)
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 ([111L; 799L; 22L; 222L; 333L; 300L; 555L; 666L; 777L; 888L; 3030L; 999L; 1000L; 2000L; 3030L; 5050L; 6000L; 8000L; 9000L; 444L]) (9L) (22L)
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 ([(-99L); (-88L); (-78L); (-66L); (-55L); (-44L); 9000L; (-33L); (-22L); (-11L); 0L; 22L; 33L; 44L; 4L; 66L; 77L; 88L; 99L; 0L]) (11L) ((-496L))
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 ([111L; 1111L; 4039L; 222L; 333L; 445L; 555L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; (-78L); 5050L; 6000L; 7000L; 8000L; 9000L; 445L; 111L]) (12L) (0L)
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 ([111L; (-33L); 1111L; 22L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 110L; 3030L; 5050L; 6000L; 8000L; 9000L; 5050L]) (13L) ((-11L))
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 ([1000000L; 200L; 3L; 40L; 5000000L; 60L; 7L; 4999999L; 8000L; 9L; 10L; 7L; 200L]) (8L) (110L)
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 ([111L; 1111L; 22L; 222L; 333L; 444L; 554L; 8999L; 666L; 777L; 888L; 999L; 1000L; 2000L; 4040L; 5050L; 6000L; 7000L; 8999L; 9000L]) (13L) (22L)
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 ([111L; 40001L; 22L; 222L; 333L; 444L; 554L; 8999L; 666L; 777L; 888L; 70L; 1000L; 2000L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (13L) (92L)
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 ([9L; 7L; 31L; 101L; 50L; 60L; 70L; 80L; 90L; 100L; 111L; 40L]) (6L) (157L)
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 ([1000L; 20L; 300L; 40000L; 301L; 100L; 500L; 10000L; 6000L; 70L; 800L; 500L; 20L]) (7L) (20L)
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-33L); (-22L); (-11L); (-1L); 11L; 22L; 33L; 44L; 5L; 55L; 66L; 77L; 88L; 99L]) (10L) ((-441L))
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 ([100L; 200L; 300L; 500L; 600L; 700L; 999L; 799L; 800L; 900L; 1000L]) (4L) (0L)
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 ([(-99L); (-89L); (-77L); (-55L); 900L; (-44L); (-22L); (-11L); (-77L)]) (7L) ((-386L))
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 ([1000000L; 20L; 301L; 5000000L; 40000L; 100L; 500L; 6000L; 70L; 7L; 70L]) (4L) (20L)
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 ([200L; 3L; 40L; 5000000L; 7L; 8000L; 9L; 10L; 2L; 7L]) (8L) (69L)
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 ([10L; 20L; 31L; 40L; 50L; 60L; 70L; 1000000L; 80L; 90L; 100L; 110L; 1000000L; 1000000L]) (6L) (211L)
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 ([1000L; 20L; 299L; 20L; 6000L; 39999L; 500L; 10000L; 6000L; 40000L]) (6L) (40L)
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 ([111L; 321L; 500L; 101L; 200L; 400L; 600L; 700L]) (2L) (0L)
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 ([299L; 1000L; 101L; 300L; 39999L; 100L; 500L; 6000L; 40000L; 800L; 20L; 500L]) (3L) (0L)
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 ([111L; 1111L; 22L; 222L; 0L; 555L; 666L; 888L; 1000L; 2000L; 3030L; 5050L; 6000L; 44L; 8000L; 9000L; 111L]) (12L) (22L)
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 ([(-99L); (-44L); (-89L); (-77L); (-55L); 900L; (-44L); (-33L); (-22L); (-11L)]) (6L) ((-364L))
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 ([200L; 2L; 40L; 60L; 7L; 8000L; 9L; 10L; 7L]) (3L) (42L)
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 ([1000L; 20L; 4039L; 300L; 40000L; 100L; 500L; 10000L; 70L; 40000L; 800L; 40000L]) (5L) (20L)
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 8000L]) (12L) (22L)
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 ([100L; 8999L; 200L; 300L; 400L; 501L; 600L; 700L; 800L; 900L; 1000L; 1000L]) (4L) (0L)
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 ([111L; 222L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 6000L; 7000L; 8000L; 9000L; 7000L; 9000L]) (5L) (0L)
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 ([(-33L); (-99L); (-99L); (-89L); 7001L; (-55L); (-44L); (-33L); (-22L); (-11L)]) (6L) ((-375L))
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 ([100L; 200L; 300L; 400L; 600L; 700L; 800L; 1000L; 1000L]) (9L) (0L)
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 ([(-99L); (-89L); (-77L); (-55L); 900L; (-44L); (-33L); (-22L); (-11L); (-77L)]) (5L) ((-320L))
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 ([111L; 1111L; 22L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 40L; 999L; 1000L; 2000L; 3030L; 5050L; 12L; 8000L; 9000L; 8000L]) (12L) (62L)
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 ([71L; 20L; 31L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 111L; 100L]) (6L) (272L)
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 ([10L; 20L; 31L; 50L; 71L; 1000000L; 80L; 90L; 100L; 110L]) (7L) (262L)
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 200L; 100L]) (3L) (0L)
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 ([1000000L; 200L; 2000L; 40L; 5000000L; 60L; 8000L; 9L; 10L; 9L]) (8L) (109L)
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 ([200L; 12L; 40L; 60L; 999L; 7L; 8000L; 9L; 7L]) (7L) (119L)
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 ([10L; 200L; 300L; 400L; 700L; 800L; 900L; 1000L; 900L]) (8L) (10L)
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 ([111L; 1111L; 22L; 222L; 333L; 300L; 6000L; 444L; 555L; 666L; 777L; 39999L; 888L; 999L; 1000L; 2000L; 110L; 3030L; 5050L; 6000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 1000L; 1000L]) (4L) (0L)
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 ([111L; 1111L; 22L; 222L; 333L; 444L; 555L; 8999L; 666L; 777L; 888L; 999L; 4039L; 1000L; 2000L; 202L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (13L) (22L)
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 ([1000L; 20L; 101L; 300L; 40000L; 500L; 10000L; 6000L; 70L; 40000L; 40000L; 300L]) (7L) (20L)
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 ([111L; 1111L; 222L; 333L; 444L; 555L; 776L; 666L; 777L; 888L; 999L; 1000L; 2000L; 8000L; 4040L; 6000L; 7000L; 8000L; 9000L; 7000L; 111L; 6000L]) (7L) (0L)
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 ([(-99L); (-99L); (-89L); (-77L); (-78L); (-55L); 900L; (-44L); (-33L); (-21L); (-22L)]) (5L) ((-442L))
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 ([299L; 1000L; 999L; 101L; 300L; 39999L; 100L; 500L; 6000L; 20L; 500L]) (4L) (0L)
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 ([1000001L; 200L; 3L; 40L; 5000001L; (-78L); 5000000L; 7L; 8000L; 9L; 7L]) (8L) ((-28L))
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 ([9L; 7L; 6000L; 31L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 111L; 40L]) (7L) (197L)
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 ([11L; 22L; 33L; 44L; 55L; 66L; 88L; 1000L; 99L]) (9L) (418L)
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 ([(-99L); (-99L); (-90L); 7001L; (-55L); (-44L); (-33L); (-22L); (-11L)]) (6L) ((-387L))
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 ([111L; 1111L; 22L; 112L; 222L; 333L; 300L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 5050L; 999L; 6000L; 8000L; 9000L; 2000L]) (12L) (22L)
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 ([100L; 200L; 300L; 500L; 600L; 700L; 799L; 800L; 899L; 1000L]) (4L) (0L)
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 ([111L; 1111L; 22L; 222L; 333L; 445L; 555L; 888L; 10000L; 23L; 999L; 1000L; 2000L; 8000L; 4040L; (-78L); 5050L; 7000L; 8000L; 9000L; 8000L]) (13L) (45L)
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 ([1000L; 20L; 300L; 40000L; 100L; 500L; 100L; 6000L; 1000001L; 70L; 800L]) (6L) (20L)
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 ([445L; 1000L; 300L; 40000L; 9999L; 100L; 500L; 10000L; 6000L; 70L; 800L; 70L]) (4L) (0L)
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 ([111L; 1111L; 22L; 333L; 444L; 555L; 666L; 777L; 888L; 10000L; 1000L; 2000L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 4040L; 22L]) (11L) (22L)
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 ([(-99L); (-77L); (-55L); 112L; 900L; (-44L); (-33L); (-22L)]) (6L) ((-275L))
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 ([599L; 1000L; 20L; 101L; 300L; 40000L; 100L; 500L; 10000L; 501L; 6000L; 70L; 40000L; 333L]) (6L) (20L)
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 ([100L; 2000L; 30000L; 400000L]) (3L) (0L)
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 ([1L; 22L; 333L; 4444L; 55555L]) (4L) (23L)
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 ([1L; 2L; 3L; 4L; 5L]) (5L) (15L)
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 ([1234L; 5678L; 9012L; 3456L]) (3L) (0L)
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 ([99L]) (1L) (99L)
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 ([1L; 2L; 3L; 4L; 5L; 6L; 7L; 8L; 9L]) (5L) (15L)
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 ([12345L; 6789L; 101112L; 131415L; 161718L]) (3L) (0L)
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 ([(-1L); (-22L); (-333L); (-4444L)]) (2L) ((-23L))
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 ([(-1L); 2L; (-3L); 4L; (-5L)]) (3L) ((-2L))
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 ([55L]) (1L) (55L)
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 ([111L; 321L; 500L; 100L; 200L; 300L; 400L; 600L]) (3L) (0L)
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 ([10L; 20L; 30L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 110L]) (6L) (210L)
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 ([10L; 20L; 30L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 110L; 100L]) (6L) (210L)
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L]) (9L) (0L)
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 ([11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L]) (4L) (110L)
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 ([10L; 20L; 30L; 40L; 60L; 70L; 80L; 90L; 100L; 110L; 90L]) (5L) (160L)
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 ([20L; 300L; 40000L; 100L; (-66L); 10000L; 6000L; 70L; 800L]) (4L) (20L)
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L]) (8L) (0L)
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L)]) (6L) ((-429L))
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 ([100L; 200L; 300L; 400L; 5000000L; 700L; 800L; 900L; 1000L]) (5L) (0L)
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 44L; 55L; 20L; 66L; 77L; 88L; 99L]) (10L) ((-495L))
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 80L; 800L]) (5L) (20L)
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 80L; 800L; 6000L]) (5L) (20L)
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 ([10L; 20L; 30L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 110L]) (5L) (150L)
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 ([111L; 1111L; 22L; 222L; 3031L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L]) (9L) ((-495L))
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); (-44L)]) (6L) ((-429L))
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 ([20L; 300L; 40000L; 5999L; 100L; 500L; 10000L; 6000L; 80L; 800L; 6000L]) (5L) (20L)
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 ([112L; 321L; 500L; 100L; 200L; 300L; 400L]) (3L) (0L)
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 ([111L; 1111L; 22L; 222L; 3031L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 2000L]) (12L) (22L)
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 80L; 800L; 6000L; 10000L]) (5L) (20L)
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 199L; 800L; 900L; 90L]) (3L) (0L)
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 ([(-99L); (-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L)]) (5L) ((-429L))
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 100L; 6000L; 70L; 800L]) (5L) (20L)
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 ([200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 9L; 10L]) (8L) (119L)
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); 44L; (-11L); 0L; 11L; 22L; 33L; 44L; 55L; 77L; 88L; 99L]) (10L) ((-429L))
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 ([10L; 20L; 30L; 40L; 50L; 60L; 70L; 90L; 100L; 6000L; 110L]) (6L) (210L)
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 ([(-99L); (-88L); 30L; (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 44L; 55L; 20L; 66L; 77L; 88L; 99L]) (9L) ((-454L))
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 ([111L; 321L; 500L; 100L; 200L; 300L; 400L; 600L; 100L]) (3L) (0L)
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L; 900L]) (7L) (0L)
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 ([111L; 321L; 500L; 100L; 300L; 400L; 600L; 700L]) (3L) (0L)
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 ([10L; 20L; 30L; 50L; 60L; 70L; 80L; 100L; 110L; 100L]) (6L) (240L)
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 55L; 66L; 77L; 88L; 99L]) (9L) ((-495L))
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 ([1111L; 22L; 222L; 3031L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 999L]) (12L) (22L)
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 ([111L; 321L; 500L; 100L; 200L; 300L; 600L; 700L]) (3L) (0L)
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 ([100L; 200L; 300L; 400L; 500L; (-88L); 700L; 800L; 1000L]) (3L) (0L)
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L)]) (5L) ((-385L))
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 ([111L; 321L; 500L; 100L; 200L; 300L; 600L; 222L; 700L]) (3L) (0L)
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 ([111L; 321L; 500L; 100L; 200L; 300L; 400L; 600L; 700L; 400L]) (3L) (0L)
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-21L); (-11L); 0L; 11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L]) (10L) ((-494L))
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 ([112L; 321L; 500L; 100L; 200L; 300L; 400L; 321L]) (3L) (0L)
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 70L; 1000L; 500L]) (9L) (70L)
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 ([112L; 321L; 500L; 100L; 200L; 300L; 400L]) (2L) (0L)
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 ([(-99L); (-88L); 30L; (-77L); (-66L); (-55L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 44L; 55L; 20L; 66L; 88L; 99L]) (9L) ((-421L))
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 1000L]) (3L) (0L)
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 1000L]) (2L) (0L)
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 101L; 1000L; 500L]) (9L) (0L)
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 ([1111L; 22L; 222L; 3031L; 333L; 444L; 555L; 666L; 778L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 999L]) (12L) (22L)
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 ([(-99L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-22L)]) (4L) ((-297L))
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L)]) (7L) ((-462L))
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 ([111L; 500L; 100L; 200L; 300L; 600L; 700L; 200L]) (3L) (0L)
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 ([111L; 320L; 500L; 100L; 200L; 300L; 600L; 222L; 700L]) (4L) (0L)
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 ([100L; 200L; 300L; 400L; 600L; 700L; 800L; 900L; 1000L; 500L]) (8L) (0L)
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 500L; 800L; 900L; 1000L; 1000L; 900L]) (3L) (0L)
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 ([101L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L]) (9L) (0L)
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 ([1000L; 20L; 300L; 40000L; 21L; 100L; 500L; 10000L; 100L; 6000L; 70L; 800L]) (5L) (41L)
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 ([111L; 321L; 500L; 100L; 200L; 300L; 400L; 600L; 700L]) (4L) (0L)
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); 5050L; (-11L); (-44L); (-44L)]) (6L) ((-429L))
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 ([1000L; 20L; 300L; 40000L; 666L; 100L; 500L; 10000L; 6000L; 80L; 800L]) (5L) (20L)
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 ([100L; 200L; 300L; 400L; 600L; 700L; 800L; 1000L; 500L]) (8L) (0L)
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 199L; 800L; 900L; 90L]) (2L) (0L)
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 ([111L; 1111L; 22L; 222L; 3031L; 333L; 444L; 555L; 600L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 2000L]) (12L) (22L)
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 1000L; 300L]) (3L) (0L)
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 ([999L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L]) (8L) (0L)
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 ([100L; 200L; 300L; 400L; 10000L; 600L; 700L; 800L; 900L; 1000L; 1000L]) (3L) (0L)
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 ([111L; 321L; 500L; 100L; 200L; 300L; 600L; 222L; 700L]) (2L) (0L)
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 ([321L; 500L; 100L; 200L; 300L; 600L; 700L]) (3L) (0L)
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 1000L; 500L]) (2L) (0L)
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 101L; 1000L; 100L; 500L]) (9L) (0L)
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 70L; 5L; 101L; 1000L; 500L]) (9L) (70L)
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 ([10L; 20L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 110L]) (6L) (250L)
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 ([100L; 200L; 300L; 400L; 600L; 700L; 800L; 1000L; 1111L]) (8L) (0L)
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 1000L]) (3L) (0L)
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 ([200L; 2L; 40L; 5000000L; 60L; 7L; 8000L; 9L; 10L]) (8L) (118L)
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 ([111L; 1111L; 22L; 222L; 3031L; 444L; 555L; 600L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 8000L; 5050L; 6000L; 7000L; 8000L; 9000L; 2000L]) (12L) (22L)
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L)]) (7L) ((-462L))
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 ([112L; 321L; 500L; 100L; 199L; 300L; 400L]) (3L) (0L)
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 ([111L; 321L; 500L; 100L; 200L; 300L; 600L; 700L]) (7L) (0L)
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 ([999L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L]) (9L) (0L)
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 ([321L; 500L; 100L; 200L; 300L; 600L; 700L]) (2L) (0L)
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 44L; 55L; 20L; 66L; 77L; 88L; 99L]) (9L) ((-495L))
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 ([321L; 77L; 100L; 300L; 66L; 600L; 700L]) (2L) (77L)
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 70L; 1000L; 500L]) (10L) (70L)
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 ([112L; 321L; 500L; 100L; 200L; 300L; 400L; 321L; 321L; 321L]) (4L) (0L)
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 ([111L; 320L; 500L; 100L; 200L; 300L; 600L; 222L; 700L; 320L]) (4L) (0L)
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L]) (2L) (0L)
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 ([321L; 500L; 100L; 200L; 300L; 600L; 700L; 100L]) (2L) (0L)
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 ([20L; 300L; 40000L; 5999L; 100L; 500L; 10000L; 80L; 800L; 6000L]) (5L) (20L)
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 ([1000L; 20L; 300L; 40000L; 666L; 100L; 500L; 10000L; 6000L; 80L; 800L]) (8L) (20L)
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 70L; 1000L; 500L; 70L]) (9L) (70L)
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 ([1000000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 800L]) (3L) (20L)
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 ([1000L; 20L; 300L; 40000L; 299L; 666L; 100L; 500L; 10000L; 6000L; 80L; 800L; 800L]) (5L) (20L)
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 ([10L; 20L; 30L; 40L; 60L; 70L; 80L; 90L; 100L; 110L]) (6L) (230L)
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); 5050L; (-11L); (-44L); (-44L); 5050L]) (6L) ((-429L))
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 ([111L; 321L; 500L; 100L; 200L; 300L; 1000L; 400L; 600L; 700L]) (4L) (0L)
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L)]) (6L) ((-429L))
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 ([200L; 300L; 400L; 5000000L; 700L; 800L; 900L; 1000L]) (5L) (0L)
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 ([200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 9L; 10L]) (9L) (129L)
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 ([(-99L); (-88L); (-77L); (-66L); (-54L); (-44L); (-33L); (-22L)]) (7L) ((-461L))
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 ([112L; 321L; 500L; 100L; 200L; 300L; 400L]) (4L) (0L)
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 ([200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 101L; 1000L; 100L; 500L; 300L]) (8L) (0L)
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-44L)]) (6L) ((-429L))
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 ([2000L; (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L)]) (7L) ((-363L))
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 500L; 800L; 900L; 1000L; 1000L; 900L]) (11L) (0L)
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 3030L; 11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L]) (9L) ((-495L))
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 ([111L; 321L; 500L; 100L; 300L; 600L; 222L; 600L]) (3L) (0L)
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 ([400L; 100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L]) (8L) (0L)
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 200L]) (2L) (0L)
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 ([999L; 200L; 300L; 400L; 800L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L]) (9L) (0L)
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-11L); (-88L)]) (5L) ((-385L))
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 80L; 800L; 6000L; 10000L]) (3L) (20L)
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 ([10L; 20L; 30L; 40L; 50L; 333L; 70L; 80L; 90L; 100L; 110L]) (7L) (220L)
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 ([111L; 320L; 500L; 100L; 200L; 300L; 600L; 222L; 700L]) (3L) (0L)
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 ([100L; 200L; 300L; 400L; 700L; 800L; 900L; 1000L; 200L]) (5L) (0L)
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 ([111L; 100L; 500L; 100L; 300L; 600L; 222L; 600L]) (3L) (0L)
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 ([321L; 77L; 100L; 300L; 66L; 321L; 600L; 700L]) (2L) (77L)
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 ([111L; 321L; 500L; 100L; 200L; 300L; 1000L; 400L; 600L; 700L]) (5L) (0L)
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 ([100L; 300L; 400L; 700L; 800L; 900L; 1000L; 200L]) (5L) (0L)
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 ([10L; 20L; 30L; 49L; 60L; 70L; 80L; 100L; 110L; 100L]) (6L) (239L)
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); 5050L; (-11L); (-44L); (-44L)]) (3L) ((-264L))
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 80L; 800L; 6000L; 10000L]) (5L) (20L)
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 ([1000L; 20L; 300L; 40000L; 10000L; 100L; 500L; 10000L; 6000L; 80L; 800L; 6000L]) (5L) (20L)
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 ([111L; 500L; 100L; 200L; 300L; 600L; 222L; 700L]) (3L) (0L)
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 11L; 80L; 800L; 6000L; 10000L]) (3L) (20L)
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 ([100L; 200L; 400L; 500L; 600L; 700L; 199L; 800L; 900L; 90L]) (3L) (0L)
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 ([800L; 500L; 100L; 200L; 300L; 600L; 700L]) (2L) (0L)
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 ([100L; 6L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 1000L; 300L]) (3L) (6L)
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 ([(-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L)]) (6L) ((-363L))
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 44L; 6000L; 80L; 800L]) (5L) (20L)
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 80L; 800L; 101L; 6000L; 10000L]) (5L) (20L)
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); 5050L; (-12L); (-44L); (-44L); 5050L]) (5L) ((-385L))
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 ([1111L; 22L; 222L; 3031L; 333L; 444L; 555L; 666L; 778L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 999L; 5050L]) (12L) (22L)
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 ([111L; 1111L; 22L; 222L; 3031L; 444L; 555L; 600L; 776L; 775L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 321L; 8000L; 5050L; 6000L; 7000L; 8000L; 9000L; 2000L]) (22L) (22L)
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 ([20L; 300L; 40000L; 5999L; 100L; 500L; 10000L; 6000L; 80L; 800L; 6000L]) (9L) (100L)
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 ([200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 101L; 1000L; 100L; 500L; 111L]) (8L) (0L)
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 ([100L; 900L; 299L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 1000L]) (2L) (0L)
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 ([100L; 200L; 300L; 400L; 500L; 600L; 320L; 800L; 70L; 1000L; 500L]) (9L) (70L)
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 ([111L; 500L; 100L; 200L; 300L; 600L; 222L; 112L; 700L]) (3L) (0L)
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-11L); (-44L)]) (6L) ((-429L))
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 ([100L; 200L; 300L; (-88L); 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 1000L]) (4L) ((-88L))
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 55L; 66L; 77L; 88L; 99L]) (10L) ((-495L))
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 ([(-88L); 2000L; (-77L); (-66L); (-55L); (-44L); (-22L); (-11L)]) (7L) ((-352L))
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 ([200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L]) (9L) (0L)
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 500L; 800L; 900L; 1000L; 1000L; 900L; 800L]) (3L) (0L)
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-21L); (-11L); 0L; 11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L]) (11L) ((-483L))
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 ([(-99L); (-88L); (-77L); (-66L); (-88L); (-55L); (-44L); (-33L); (-22L); (-11L); (-44L)]) (6L) ((-473L))
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 ([100L; 200L; 300L; 400L; 600L; 700L; 800L; 900L; 1000L; 500L; 700L]) (8L) (0L)
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 ([112L; 321L; 500L; 100L; 199L; 299L; 300L; 400L]) (3L) (0L)
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L; (-22L)]) (12L) ((-462L))
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 ([999L; 200L; 300L; 400L; 500L; 600L; 899L; 700L; 800L; 900L; 1000L; 500L]) (9L) (0L)
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 ([111L; 321L; 500L; 100L; 200L; 300L; 400L; 600L]) (2L) (0L)
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 ([111L; 321L; 500L; 100L; 200L; 300L; 400L; 600L; 700L; 400L; 111L]) (3L) (0L)
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 ([1000L; 20L; 300L; 40000L; 111L; 500L; 10000L; 6000L; 80L; 800L; 6000L]) (5L) (20L)
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 ([200L; 300L; 400L; 7000L; 600L; 700L; 800L; 900L; 101L; 1000L; 100L; 500L; 300L]) (8L) (0L)
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 ([111L; 500L; 100L; 200L; 300L; 600L; 222L; 700L]) (4L) (0L)
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 ([200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 101L; 1000L; 100L; 500L; 111L]) (7L) (0L)
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 ([500L; 100L; 200L; 300L; 600L; 222L; 700L]) (3L) (0L)
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 ([3L; 20L; 30L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 110L]) (7L) (273L)
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 ([10L; 20L; 30L; 40L; 50L; 60L; 70L; 80L; 90L; 110L; 100L]) (6L) (210L)
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 ([321L; 100L; 200L; 300L; 600L; 700L; 100L]) (2L) (0L)
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 ([100L; 200L; 300L; 400L; 500L; 600L; 320L; 800L; 70L; 1000L; 500L; 70L]) (9L) (70L)
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 ([20L; 300L; 40000L; 5999L; 100L; 500L; 10000L; 6000L; 80L; 800L; 6000L]) (4L) (20L)
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 80L; 800L; 101L; 6000L; 10000L]) (3L) (20L)
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 ([1000L; 20L; 300L; 40000L; 21L; 888L; 500L; 10000L; 100L; 6000L; 70L; 800L]) (5L) (41L)
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 ([111L; 1111L; 22L; 222L; 3031L; 444L; 555L; 600L; 776L; 775L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 321L; 8000L; 5050L; 6000L; 7000L; 8000L; 9000L; 2000L]) (23L) (22L)
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); 5050L; (-11L); (-44L); (-44L); 5050L; (-99L)]) (6L) ((-429L))
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 ([500L; 100L; 200L; 222L; 700L; 600L]) (2L) (0L)
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 ([200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 10L; 10L]) (8L) (120L)
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 ([200L; 300L; 400L; 5000000L; 700L; 50L; 800L; 900L; 1000L]) (5L) (0L)
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 ([100L; 200L; 300L; (-88L); 400L; 500L; 600L; 66L; 700L; 800L; 900L; 1000L; 1000L]) (4L) ((-88L))
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 ([100L; 200L; 300L; (-88L); 400L; 500L; 600L; 700L; 800L; 801L; 900L; 1000L; 1000L]) (4L) ((-88L))
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 44L; 55L; 20L; 66L; 77L; 88L; 99L; 11L]) (10L) ((-495L))
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 ([999L; 200L; 1001L; 300L; 400L; 800L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L]) (7L) (0L)
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L]) (7L) (0L)
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 199L; 800L; 900L; 90L; 300L]) (3L) (0L)
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 ([100L; 200L; 300L; 400L; 500L; 600L; 555L; 800L; 70L; 1000L; 500L; 320L]) (9L) (70L)
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 ([111L; (-66L); 500L; 100L; 200L; 300L; 600L; 222L; 700L; 320L]) (4L) ((-66L))
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 ([1000000L; 200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 9L; 10L]) (7L) (110L)
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 ([111L; 321L; 500L; 100L; 200L; 300L; 600L; 222L; 700L; 300L]) (3L) (0L)
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 ([111L; 500L; 100L; 200L; 300L; 600L; 222L; 700L; 222L]) (3L) (0L)
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 ([(-99L); (-88L); (-77L); (-55L); (-44L); (-33L); 5050L; (-12L); (-44L); (-44L); 5050L]) (5L) ((-363L))
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 1000L; 500L]) (3L) (0L)
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 ([(-99L); (-88L); (-77L); (-66L); 67L; (-55L); (-44L); (-33L); (-22L); (-11L); 3030L; 11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L]) (9L) ((-417L))
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 80L; 800L; 101L; 6000L; 10000L]) (4L) (20L)
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 ([(-99L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 55L; 66L; 77L; 88L; 99L]) (10L) ((-396L))
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 ([111L; 500L; 100L; 200L; 300L; 600L; 700L; 200L; 600L]) (2L) (0L)
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 ([10L; 20L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 110L; 110L]) (6L) (250L)
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 ([200L; 3L; 40L; 5000000L; 8L; 60L; 7L; 8000L; 9L; 10L]) (9L) (127L)
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 ([200L; 300L; 400L; 5000000L; 700L; 800L; 900L; 5000000L]) (5L) (0L)
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 ([10L; 20L; 30L; 40L; 50L; 60L; 70L; 90L; 100L; 110L]) (7L) (280L)
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 776L; 1000L; 500L]) (2L) (0L)
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 ([111L; 500L; 100L; 200L; 300L; 600L; 222L; 112L; 700L; 200L]) (3L) (0L)
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L; (-22L); 88L]) (12L) ((-462L))
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 ([112L; 321L; 500L; 100L; 200L; 300L; 400L; 321L; 321L; 321L]) (3L) (0L)
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 ([999L; 200L; 300L; 400L; 500L; 600L; 1000L; 899L; 700L; 800L; 900L; 1000L; 500L]) (9L) (0L)
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 ([111L; 1111L; 22L; 222L; 3031L; 444L; 555L; 600L; 77L; 775L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 321L; 8000L; 5050L; 6000L; 7000L; 8000L; 9000L; 2000L; 999L]) (23L) (99L)
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 ([(-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); (-77L); (-11L)]) (6L) ((-363L))
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 ([100L; 499L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 101L; 1000L; 100L; 500L]) (9L) (0L)
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 ([500L; 100L; 200L; 300L; 600L; 222L; 700L]) (5L) (0L)
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 ([111L; 3L; 321L; 500L; 21L; 300L; 600L; 222L; 600L]) (3L) (3L)
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 ([111L; 320L; 500L; 100L; 200L; 300L; 600L; 222L; 112L; 700L]) (3L) (0L)
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 ([111L; 500L; 100L; 200L; 300L; 600L; 700L; 200L; 200L]) (3L) (0L)
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 ([999L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L; 1000L]) (8L) (0L)
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 ([111L; 1111L; 22L; 222L; 3031L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 6001L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 55L; 66L; 77L; 88L; 99L; (-99L)]) (10L) ((-495L))
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 ([10L; 20L; 30L; 40L; 50L; 60L; 70L; 80L; 90L; 110L; 100L]) (7L) (280L)
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 ([321L; 200L; 300L; 600L; 700L; 100L]) (2L) (0L)
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 ([(-99L); (-88L); (-77L); 67L; (-55L); (-44L); (-33L); (-22L); (-11L); 3030L; 11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L]) (10L) ((-362L))
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 ([111L; 100L; 500L; 100L; 300L; 222L; 600L]) (3L) (0L)
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 ([1111L; 22L; 222L; 3031L; 333L; 444L; 555L; 666L; 778L; 888L; 999L; 1000L; 2001L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 999L]) (12L) (22L)
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 ([200L; 300L; 400L; 5000000L; 700L; 800L; 900L; 5000000L]) (4L) (0L)
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L]) (6L) (0L)
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 ([111L; 500L; 100L; 200L; 300L; 600L; 222L; 700L]) (5L) (0L)
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 ([999L; 200L; 1001L; 300L; 400L; 800L; 500L; 600L; 700L; 800L; 900L; 500L]) (7L) (0L)
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-33L); (-22L); (-11L); 3030L; 11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L]) (9L) ((-451L))
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 500L; 800L; 900L; 1000L; 1000L; 900L; 800L; 100L]) (3L) (0L)
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 ([100L; 200L; 300L; 400L; 600L; 700L; 800L; 7000L; 500L]) (8L) (0L)
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 ([111L; 1111L; 22L; 222L; 3031L; 23L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 6001L; 7000L; 8000L; 9000L]) (12L) (45L)
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 ([(-99L); (-88L); (-77L); 67L; (-55L); (-44L); (-33L); (-22L); (-11L); 3030L; (-88L); 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L]) (10L) ((-362L))
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 ([3L; 20L; 30L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 110L; 80L]) (7L) (273L)
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 ([200L; 3L; 40L; 5000000L; 8L; 60L; 7L; 8000L; 9L; 10L; 60L]) (9L) (127L)
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 ([1000L; (-89L); 300L; 40000L; 666L; 100L; 500L; 10000L; 6000L; 80L; 800L; 6000L]) (9L) ((-89L))
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 ([111L; 1111L; 22L; 222L; 3031L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 334L; 9000L; 2000L; 9000L]) (12L) (22L)
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 ([10L; 20L; 30L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 110L; 100L]) (7L) (280L)
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 ([200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 101L; 1000L; 100L; 500L; 6001L]) (7L) (0L)
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-100L); (-22L)]) (7L) ((-462L))
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 45L; 6000L; 80L; 800L]) (5L) (20L)
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 ([100L; 200L; 300L; 400L; 10000L; 600L; 700L; 800L; 900L; 1000L; 1000L]) (8L) (0L)
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 ([111L; (-54L); 500L; 100L; 200L; 300L; 600L; 222L; 700L; 222L]) (3L) ((-54L))
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 ([999L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L; 1000L; 1000L]) (8L) (0L)
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 ([(-99L); (-99L); (-88L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L)]) (5L) ((-407L))
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 199L; 800L; 900L; 90L; 600L]) (2L) (0L)
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 ([111L; 321L; 500L; 100L; 200L; 300L; 400L; 444L; 600L; 700L; 400L]) (3L) (0L)
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 ([111L; 321L; 500L; 101L; 200L; 300L; 400L; 600L; 700L; 200L]) (3L) (0L)
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 ([100L; 200L; 300L; 100L; 400L; 500L; 600L; 700L; 199L; 800L; 900L; 90L]) (3L) (0L)
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 ([111L; 321L; 500L; 100L; 200L; 300L; 400L; 600L; 700L; 400L; 111L]) (4L) (0L)
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 ([(-99L); (-88L); (-77L); (-87L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 55L; 66L; 77L; 88L; 99L]) (10L) ((-582L))
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 ([(-99L); (-88L); (-77L); (-66L); (-88L); (-55L); (-44L); (-33L); (-22L); 777L; (-44L)]) (5L) ((-418L))
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 ([100L; 200L; 300L; 100L; 400L; 500L; 600L; 700L; 199L; 800L; 900L; 90L; 100L]) (3L) (0L)
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 ([(-99L); (-88L); (-77L); (-66L); (-88L); (-55L); (-44L); (-33L); (-22L); 777L; (-44L); (-44L)]) (5L) ((-418L))
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 ([111L; 320L; 500L; 100L; 200L; 300L; 600L; 222L; 700L; 320L]) (5L) (0L)
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 55L; 66L; 88L; 99L]) (9L) ((-495L))
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 ([100L; 200L; 499L; 300L; 400L; 500L; 600L; 700L; 800L; 70L; 1000L; 500L; 499L]) (9L) (0L)
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 ([111L; 3L; 321L; 500L; 21L; 300L; 600L; 222L; 600L; 222L]) (3L) (3L)
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 ([200L; 300L; 400L; 600L; 700L; 800L; 900L; 1000L; 500L]) (8L) (0L)
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 ([1000L; 20L; 300L; 40000L; 100L; 500L; 801L; 10000L; 100L; 6000L; 70L; 800L]) (5L) (20L)
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 199L; 800L; 900L; 5999L; 90L; 300L]) (2L) (0L)
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 ([111L; 1111L; 22L; 222L; 3031L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 22L]) (12L) (22L)
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L; 1000L]) (6L) (0L)
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 ([100L; 499L; 300L; 400L; 500L; 600L; 700L; 66L; 900L; 101L; 1000L; 100L; 500L]) (9L) (66L)
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 ([10L; 20L; 30L; 40L; 60L; 80L; 90L; 100L; 110L]) (6L) (240L)
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 ([999L; 200L; 300L; 400L; 500L; 600L; 700L; 900L; 1000L; 500L; 1000L]) (8L) (0L)
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 ([100L; 200L; 300L; 111L; 600L; 700L; 800L; 900L; 500L; 500L]) (9L) (0L)
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 ([1000L; 20L; 300L; 40000L; (-11L); 100L; 500L; 10000L; 6000L; 80L; 800L; 6000L]) (5L) (9L)
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 ([100L; 200L; 300L; 100L; 400L; 500L; 600L; 700L; 199L; 800L; 900L; 90L; 100L]) (2L) (0L)
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 1000L; 500L]) (3L) (0L)
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 ([111L; 321L; 500L; 200L; 300L; 400L; 600L; 700L; 9000L; 111L]) (3L) (0L)
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 ([112L; (-88L); (-77L); (-66L); 67L; (-55L); (-44L); (-33L); (-22L); (-11L); 3030L; 11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L]) (8L) ((-296L))
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 ([111L; 321L; 500L; 100L; 200L; 300L; 400L; 600L; 700L; 400L; 100L]) (2L) (0L)
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 ([1111L; 22L; 222L; 889L; 3031L; 333L; 444L; 555L; 666L; 778L; 888L; 999L; 1000L; 2000L; 400L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 999L; 3031L]) (12L) (22L)
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 45L; 6000L; 80L; 800L]) (6L) (20L)
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 ([100L; 200L; 300L; 400L; 600L; 700L; 800L; 1000L]) (7L) (0L)
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 ([(-99L); (-88L); 11L; (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 3030L; 11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L]) (9L) ((-473L))
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 ([112L; 321L; 500L; 100L; 200L; 300L; 400L; 321L; 321L]) (3L) (0L)
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 ([200L; 300L; 400L; 5000000L; 700L; 50L; 800L; 900L; 301L; 1000L]) (5L) (0L)
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 ([200L; 3L; 40L; 5000000L; 60L; 7L; 8000L; 10L; 10L; 40L]) (9L) (130L)
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 ([1000L; 300L; 40000L; 666L; 100L; 500L; 10000L; 6000L; 80L; 800L]) (6L) (0L)
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 ([111L; 320L; 500L; 100L; 200L; 300L; 600L; 222L; 700L; 320L; 100L; 600L]) (4L) (0L)
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 ([100L; 300L; 400L; 700L; 800L; 900L; 1000L; 200L]) (6L) (0L)
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 ([200L; 300L; 5000000L; 700L; 50L; 800L; 900L; 1000L]) (5L) (50L)
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 ([1000000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 800L]) (2L) (20L)
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 1000L]) (11L) (0L)
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 ([1000L; 20L; 300L; 7000L; 40000L; 21L; 888L; 500L; 10000L; 100L; 6000L; 70L; 800L]) (5L) (20L)
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 ([999L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L]) (10L) (0L)
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 ([111L; 321L; 500L; 200L; 300L; 400L; 778L; 600L; 700L; 9000L; 111L]) (3L) (0L)
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 ([111L; (-54L); (-21L); 500L; 100L; 200L; 300L; 600L; 222L; 700L; (-89L)]) (3L) ((-75L))
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 ([101L; 200L; 2000L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L]) (9L) (0L)
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 ([1000L; 20L; 300L; (-88L); 40000L; 100L; 500L; 10000L; 6000L; 80L; 800L]) (5L) ((-68L))
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 100L; 6000L; 70L; 800L; 300L]) (9L) (20L)
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 ([1000L; 20L; 300L; 40000L; 10000L; 100L; 500L; 10000L; 6000L; 80L; 800L; 6000L]) (4L) (20L)
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 ([(-99L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-22L)]) (3L) ((-242L))
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 ([20L; 300L; 40000L; 5999L; 20L; 100L; 500L; 10000L; 6000L; 80L; 800L; 6000L]) (4L) (20L)
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 ([11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L; 99L]) (4L) (110L)
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 80L; 800L; 101L; 6000L; 10000L; 10000L]) (5L) (20L)
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 ([100L; 200L; 300L; 23L; 500L; 600L; 700L; 199L; 800L; 900L; 90L; 300L]) (3L) (0L)
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 ([111L; 1111L; 22L; 222L; 3031L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 3030L; 4040L; 5050L; 6000L; 7000L; 8000L; 334L; 9000L; 2000L; 9000L]) (12L) (22L)
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 ([(-99L); (-88L); (-77L); 30L; (-55L); (-44L); (-33L); (-22L)]) (5L) ((-289L))
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 ([111L; 500L; 100L; 300L; 600L; 222L; 600L]) (3L) (0L)
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 ([300L; 100L; 200L; 300L; 400L; 500L; 900L; 600L; 700L; 800L; 900L; 1000L; 1000L; 500L]) (4L) (0L)
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 ([(-99L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 55L; 66L; 77L; 88L; 99L; (-22L)]) (10L) ((-396L))
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 ([999L; 200L; 300L; 400L; 500L; 899L; 700L; 800L; 900L; 1000L; 500L]) (9L) (0L)
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 ([(-88L); (-77L); (-66L); 45L; (-55L); (-44L); (-33L); (-22L); 9000L; (-55L)]) (6L) ((-285L))
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 ([20L; 30L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 110L]) (6L) (270L)
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 ([100L; 200L; 300L; 400L; 500L; 600L; 401L; 700L; 800L; 900L; 1000L; 1000L]) (2L) (0L)
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 ([100L; 200L; 300L; 400L; 500L; 600L; 401L; 700L; 800L; 900L; 1000L; 1000L]) (3L) (0L)
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 ([11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 5050L; 99L; 99L]) (4L) (110L)
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 55L; 66L; 77L; 88L; 99L]) (3L) ((-264L))
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 ([112L; 321L; 500L; 100L; 200L; 300L; 400L; 321L; 321L; 321L]) (5L) (0L)
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); 5050L; (-11L); (-44L); (-44L); 5050L; (-99L)]) (7L) ((-462L))
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 ([999L; 200L; 300L; 400L; 500L; 600L; 199L; 700L; 800L; 900L; 1000L; 500L; 1000L; 1000L]) (8L) (0L)
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 ([(-88L); 2000L; (-77L); (-66L); (-55L); (-44L); (-22L); (-11L)]) (8L) ((-363L))
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 ([200L; 300L; 400L; 500L; 700L; 800L; 900L; 101L; 1000L; 100L; 500L; 111L]) (7L) (0L)
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 70L; 5L; 101L; 1000L; 500L]) (8L) (0L)
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 ([400L; 100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L; 800L]) (8L) (0L)
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 ([999L; 200L; 300L; 400L; 800L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L]) (11L) (0L)
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 ([111L; 320L; 500L; 100L; 200L; 300L; 222L; 600L; 222L; 112L; 700L]) (3L) (0L)
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 199L; 800L; 900L; 90L; 300L]) (2L) (0L)
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 ([100L; 499L; 300L; 400L; 500L; 600L; 700L; 800L; 101L; 1000L; 500L]) (9L) (0L)
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 ([999L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L]) (8L) (0L)
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 ([100L; 200L; 300L; 400L; 600L; 700L; 800L; 7000L; 500L; 800L]) (8L) (0L)
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 ([1000L; 20L; 300L; 7000L; 40000L; 21L; 888L; 500L; 10000L; 100L; 6000L; 70L; 800L]) (9L) (41L)
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 ([200L; 400L; 5000000L; 700L; 301L; 800L; 900L; 301L; 1000L]) (5L) (0L)
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 ([100L; 200L; 300L; 400L; 500L; 600L; 699L; 800L; 900L; 1000L; 500L]) (7L) (0L)
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 ([1000L; 20L; 300L; 40000L; (-11L); 100L; 500L; 10000L; 6000L; 800L; 6000L]) (5L) (9L)
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 ([111L; 320L; 500L; 100L; 200L; 300L; 600L; 222L; 4L; 320L; 100L; 600L]) (4L) (0L)
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 ([111L; (-54L); 500L; 100L; 200L; 300L; 600L; 222L; 700L; (-89L)]) (3L) ((-54L))
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 ([100L; 200L; 300L; 400L; 600L; 700L; 800L; 7000L; 500L; 800L]) (7L) (0L)
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 ([111L; 1111L; 22L; 222L; 3031L; 333L; 444L; 555L; 666L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 5050L; 3030L; 6001L; 7000L; 8000L; 9000L]) (12L) (22L)
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 ([100L; 70L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L]) (6L) (70L)
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 ([10L; 20L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 110L; 100L]) (6L) (250L)
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 199L; 800L; 900L; 90L]) (4L) (0L)
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 ([200L; 300L; 5000000L; 700L; 800L; 900L; 1001L; 1000L]) (5L) (0L)
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 ([20L; 30L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 110L; 50L]) (6L) (270L)
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 ([(-99L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 55L; 66L; 77L; 88L; 99L; (-88L)]) (10L) ((-396L))
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 ([(-99L); (-88L); (-77L); (-66L); (-88L); (-55L); (-44L); (-33L); (-22L); 777L; (-44L)]) (4L) ((-330L))
    printfn "ok 949 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 950 ([100L; 200L; 300L; 400L; 500L; 600L; 320L; 800L; 70L; 1000L; 500L; 70L]) (8L) (0L)
    printfn "ok 950 HEP_OK_TOKEN"
    check 951 ([(-99L); (-77L); (-66L); (-55L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 55L; 66L; 77L; 88L; 99L; (-88L)]) (11L) ((-297L))
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 ([1111L; 22L; 222L; 889L; 3031L; 333L; 444L; 555L; 666L; 778L; 888L; 999L; 1000L; 2000L; 400L; 3031L; 4040L; 5050L; 6000L; 7000L; 8000L; 9000L; 999L; 3031L]) (12L) (22L)
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 ([(-99L); (-88L); (-66L); (-54L); (-44L); (-33L); (-22L)]) (7L) ((-406L))
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 ([(-99L); (-88L); 11L; (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 3030L; 11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L]) (10L) ((-484L))
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 ([321L; 200L; 300L; 600L; 1000000L; 700L; 100L]) (2L) (0L)
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 ([999L; 200L; 300L; (-22L); 500L; 600L; 700L; 800L; 900L; 1000L]) (8L) ((-22L))
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 ([100L; 200L; 300L; (-88L); 1001L; 500L; 600L; 700L; 800L; 801L; 900L; 1000L; 1000L; 1000L]) (4L) ((-88L))
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 ([(-88L); (-77L); (-66L); 45L; (-54L); (-44L); (-33L); (-22L); 9000L; (-55L)]) (6L) ((-284L))
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 ([111L; 321L; 500L; 200L; 400L; 600L; 700L; 9000L; 111L]) (3L) (0L)
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 ([10L; 20L; 30L; (-89L); 40L; 60L; 80L; 90L; 100L; 110L]) (6L) (71L)
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 ([111L; 1111L; 22L; 222L; 3031L; 444L; 555L; 600L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 0L; 5050L; 6000L; 7000L; 8000L; 9000L; 2000L]) (12L) (22L)
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 ([200L; 300L; 400L; 5000000L; 700L; 800L; 900L; 1000L]) (4L) (0L)
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 ([20L; 300L; 40000L; 5999L; 100L; 501L; 10000L; 5999L; 6000L; 80L; 800L; 6000L]) (5L) (20L)
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 ([111L; 1111L; 22L; 222L; 3031L; 444L; 555L; 600L; 777L; 888L; 999L; 1000L; 2000L; 3030L; 4040L; 0L; 5050L; 6000L; 7000L; 8000L; 9000L; 2000L; 1000L]) (13L) (22L)
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 ([112L; 555L; 500L; 100L; 201L; 300L; 400L]) (2L) (0L)
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 ([999L; 200L; 1001L; 300L; 400L; 800L; (-88L); 600L; 700L; 800L; 900L; 1000L; 500L]) (7L) ((-88L))
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 ([111L; 500L; 200L; 300L; 600L; 222L; 700L; 222L]) (3L) (0L)
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 ([11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 3030L; 5050L; 99L; 99L]) (4L) (110L)
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-11L); (-89L)]) (4L) ((-330L))
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 ([1000L; 300L; 40000L; 100L; 500L; 10000L; 11L; 80L; 800L; 6000L; 10000L]) (3L) (0L)
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-55L); (-33L); 5050L; (-11L); (-44L); (-44L)]) (3L) ((-264L))
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 70L; (-21L); 500L]) (11L) (49L)
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 ([100L; 499L; 200L; 300L; 400L; 500L; 600L; 700L; 800L; 900L; 1000L; 500L; 900L]) (7L) (0L)
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 ([800L; 500L; 100L; 200L; 300L; 600L; 700L; 100L]) (2L) (0L)
    printfn "ok 974 HEP_OK_TOKEN"
    check 975 ([1000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 100L; 6000L; 99L; 70L; 800L]) (5L) (20L)
    printfn "ok 975 HEP_OK_TOKEN"
    check 976 ([1000L; 20L; 300L; 40000L; 100L; 10000L; 6000L; 80L; 800L; 6000L; 10000L]) (3L) (20L)
    printfn "ok 976 HEP_OK_TOKEN"
    check 977 ([100L; 200L; 300L; 400L; 500L; 600L; 700L; 199L; 800L; 900L; 90L]) (9L) (0L)
    printfn "ok 977 HEP_OK_TOKEN"
    check 978 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-11L)]) (6L) ((-429L))
    printfn "ok 978 HEP_OK_TOKEN"
    check 979 ([100L; 499L; 300L; 400L; 500L; 600L; 700L; 800L; 101L; 1000L; 500L; 100L; 100L]) (8L) (0L)
    printfn "ok 979 HEP_OK_TOKEN"
    check 980 ([111L; 500L; 100L; 200L; 100L; 300L; 600L; 222L; 112L; 700L; 200L]) (3L) (0L)
    printfn "ok 980 HEP_OK_TOKEN"
    check 981 ([100L; 200L; 300L; 100L; 400L; 500L; 599L; 700L; 199L; 800L; 900L; 90L; 100L]) (3L) (0L)
    printfn "ok 981 HEP_OK_TOKEN"
    check 982 ([100L; 200L; 300L; 400L; 599L; 500L; 600L; 320L; 800L; 70L; 1000L; 500L]) (9L) (0L)
    printfn "ok 982 HEP_OK_TOKEN"
    check 983 ([111L; 321L; 500L; 100L; 200L; 300L; 400L; 600L; 700L; 100L]) (5L) (0L)
    printfn "ok 983 HEP_OK_TOKEN"
    check 984 ([112L; 321L; 500L; 100L; 200L; 300L; 400L; 321L; 321L; 321L; 112L]) (4L) (0L)
    printfn "ok 984 HEP_OK_TOKEN"
    check 985 ([200L; 300L; 5000000L; 700L; 50L; 800L; 900L; 1000L; 900L]) (5L) (50L)
    printfn "ok 985 HEP_OK_TOKEN"
    check 986 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-22L)]) (6L) ((-429L))
    printfn "ok 986 HEP_OK_TOKEN"
    check 987 ([111L; 321L; 500L; 200L; 300L; 400L; 600L; 700L; 9000L; 111L]) (4L) (0L)
    printfn "ok 987 HEP_OK_TOKEN"
    check 988 ([100L; 200L; 300L; 400L; 500L; 600L; 800L; 70L; 1000L; 500L]) (9L) (70L)
    printfn "ok 988 HEP_OK_TOKEN"
    check 989 ([1000L; 20L; 300L; 40000L; 666L; 100L; 500L; 10000L; 6000L; 80L; 800L]) (4L) (20L)
    printfn "ok 989 HEP_OK_TOKEN"
    check 990 ([321L; 77L; 100L; 300L; 66L; 600L; 700L]) (1L) (0L)
    printfn "ok 990 HEP_OK_TOKEN"
    check 991 ([20L; 70L; 30L; 40L; 50L; 60L; 70L; 80L; 90L; 100L; 110L; 50L]) (6L) (270L)
    printfn "ok 991 HEP_OK_TOKEN"
    check 992 ([100L; 200L; 300L; 600L; 700L; 800L; 1000L]) (3L) (0L)
    printfn "ok 992 HEP_OK_TOKEN"
    check 993 ([500L; 100L; 222L; 700L; 600L]) (2L) (0L)
    printfn "ok 993 HEP_OK_TOKEN"
    check 994 ([111L; 321L; 500L; 100L; 200L; 300L; 600L; 222L; 700L; 321L]) (3L) (0L)
    printfn "ok 994 HEP_OK_TOKEN"
    check 995 ([1000L; 20L; 300L; 40000L; (-11L); 100L; 500L; 10000L; 6000L; 800L; 6000L]) (4L) (20L)
    printfn "ok 995 HEP_OK_TOKEN"
    check 996 ([100L; 200L; 300L; (-88L); 1001L; 500L; 600L; 700L; 800L; 801L; 900L; 1000L; 1000L; 1000L; 1000L]) (4L) ((-88L))
    printfn "ok 996 HEP_OK_TOKEN"
    check 997 ([1000L; 20L; 300L; 40000L; 100L; 500L; 6000L; 80L; 800L; 6000L; 10000L; 10000L]) (3L) (20L)
    printfn "ok 997 HEP_OK_TOKEN"
    check 998 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-33L); (-22L); (-11L); 3030L; 11L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L; 66L]) (9L) ((-451L))
    printfn "ok 998 HEP_OK_TOKEN"
    check 999 ([(-99L); (-88L); (-77L); 67L; (-55L); (-44L); (-33L); (-22L); (-11L); 3030L; (-88L); 78L; 22L; 33L; 44L; 55L; 66L; 77L; 88L; 99L]) (10L) ((-362L))
    printfn "ok 999 HEP_OK_TOKEN"
    ()

let chunk0020 () =
    check 1000 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); 888L; 44L; (-11L); 0L; 11L; 22L; 33L; (-12L); 44L; 55L; 77L; 88L; 99L]) (11L) ((-429L))
    printfn "ok 1000 HEP_OK_TOKEN"
    check 1001 ([799L; 1000000L; 20L; 300L; 40000L; 100L; 500L; 10000L; 6000L; 70L; 800L]) (3L) (20L)
    printfn "ok 1001 HEP_OK_TOKEN"
    check 1002 ([(-99L); (-88L); (-77L); (-66L); (-55L); (-44L); (-33L); (-22L); (-11L); 0L; 11L; 22L; 33L; 44L; 55L; 20L; 66L; 77L; 88L; 99L; (-44L)]) (10L) ((-495L))
    printfn "ok 1002 HEP_OK_TOKEN"
    check 1003 ([100L; 200L; 300L; 400L; 500L; 600L; (-54L); 700L; 800L; 1000L]) (3L) (0L)
    printfn "ok 1003 HEP_OK_TOKEN"
    check 1004 ([111L; 320L; 500L; 100L; 200L; 300L; 222L; 600L; 222L; 112L; 319L; 700L]) (3L) (0L)
    printfn "ok 1004 HEP_OK_TOKEN"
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
