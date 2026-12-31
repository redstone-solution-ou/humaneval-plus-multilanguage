module Test

open System
open Solution

let check (c: int) (operators: string list) (operands: int64 list) (expected: bigint) : unit =
    let actual: bigint = doAlgebra operators operands
    if actual <> expected then
        failwithf "case %d: got %s, expected %s" c (actual.ToString()) (expected.ToString())

let chunk0000 () =
    check 0 ["**"; "*"; "+"] [2L; 3L; 4L; 5L] (37I)
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 ["+"; "*"; "-"] [2L; 3L; 4L; 5L] (9I)
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 ["//"; "*"] [7L; 3L; 4L] (8I)
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 ["+"; "-"; "*"; "//"] [5L; 2L; 3L; 4L; 7L] (6I)
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 ["**"; "-"; "//"] [9L; 2L; 5L; 3L] (80I)
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 ["*"; "-"; "*"; "//"] [3L; 6L; 2L; 4L; 2L] (14I)
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 ["-"; "//"; "+"; "*"] [10L; 2L; 4L; 3L; 6L] (28I)
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 ["+"; "-"; "*"; "**"] [2L; 3L; 4L; 5L; 2L] ((-95I))
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 ["*"; "+"; "-"] [1L; 2L; 3L; 4L] (1I)
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 ["-"; "+"; "*"; "**"] [5L; 4L; 3L; 2L; 1L] (7I)
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 ["*"; "//"; "-"] [10L; 5L; 3L; 2L] (14I)
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 ["**"; "+"; "-"] [3L; 2L; 1L; 4L] (6I)
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 ["*"; "+"; "//"] [2L; 5L; 3L; 8L] (10I)
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 ["-"; "+"; "*"; "**"] [5L; 3L; 3L; 2L; 1L] (8I)
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 ["*"; "-"; "*"] [10L; 5L; 3L; 2L] (44I)
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 ["-"; "//"; "-"] [10L; 5L; 3L; 2L] (7I)
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 ["*"; "*"; "-"] [10L; 5L; 3L; 2L] (148I)
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 ["-"; "+"; "*"; "**"] [5L; 3L; 3L; 2L; 2L] (14I)
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 ["*"; "*"; "-"] [9L; 10L; 3L; 2L] (268I)
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 ["*"; "-"; "*"; "//"] [2L; 6L; 2L; 4L; 2L] (8I)
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 ["+"; "-"; "*"; "*"] [2L; 3L; 4L; 5L; 2L] ((-35I))
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 ["*"; "+"; "//"] [2L; 3L; 8L; 5L] (7I)
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 ["-"; "//"; "+"; "*"] [9L; 2L; 4L; 3L; 6L] (27I)
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 ["*"; "+"; "//"] [2L; 5L; 4L; 8L] (10I)
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 ["*"; "-"; "**"] [10L; 5L; 3L; 2L] (41I)
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 ["-"; "+"; "*"; "**"] [5L; 3L; 2L; 2L; 2L] (10I)
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 ["-"; "//"; "+"] [10L; 2L; 4L; 3L] (13I)
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 ["*"; "//"; "//"] [2L; 5L; 8L; 5L] (0I)
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 ["-"; "//"; "-"] [10L; 2L; 3L; 2L] (8I)
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 ["*"; "//"] [2L; 5L; 5L] (2I)
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 ["-"; "+"; "**"; "**"] [5L; 3L; 3L; 2L; 2L] (83I)
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 ["**"; "**"; "//"] [9L; 2L; 5L; 3L] (1144561273430837494885949696427I)
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 ["*"; "-"; "*"; "//"] [2L; 6L; 2L; 3L; 2L] (9I)
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 ["*"; "//"; "+"] [2L; 5L; 8L; 5L] (6I)
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 ["-"; "+"; "*"; "**"] [5L; 4L; 3L; 2L; 2L] (13I)
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 ["//"; "//"; "+"] [2L; 4L; 3L; 4L] (4I)
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 ["+"; "//"; "//"] [2L; 5L; 4L; 8L] (2I)
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 ["**"; "//"; "//"] [2L; 5L; 4L; 8L] (1I)
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 ["**"; "+"; "//"] [2L; 5L; 4L; 8L] (32I)
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 ["*"; "//"; "//"] [2L; 3L; 8L; 5L] (0I)
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 ["-"; "//"; "+"; "*"; "*"] [10L; 2L; 4L; 2L; 6L; 2L] (34I)
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 ["*"; "-"; "*"; "*"] [10L; 5L; 3L; 2L; 5L] (20I)
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 ["**"; "+"; "-"] [3L; 2L; 0L; 4L] (5I)
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 ["-"; "+"; "*"; "**"] [5L; 5L; 3L; 2L; 2L] (12I)
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 ["-"; "//"; "+"; "*"; "*"] [10L; 2L; 4L; 2L; 5L; 2L] (30I)
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 ["**"; "**"; "//"] [9L; 2L; 5L; 4L] (858420955073128121164462272320I)
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 ["-"; "-"; "+"; "*"; "*"] [10L; 2L; 4L; 2L; 5L; 2L] (24I)
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 ["*"; "*"; "-"] [10L; 4L; 3L; 2L] (118I)
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 ["-"; "+"; "*"; "**"] [8L; 4L; 2L; 2L; 2L] (12I)
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 ["+"; "//"; "*"; "**"] [2L; 3L; 4L; 5L; 2L] (2I)
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 ["//"; "+"; "//"] [2L; 4L; 3L; 4L] (0I)
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 ["-"; "+"; "-"; "**"] [5L; 4L; 3L; 2L; 1L] (2I)
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 ["-"; "+"; "**"; "**"] [5L; 5L; 3L; 2L; 2L] (81I)
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 ["-"; "+"; "**"] [5L; 3L; 3L; 2L] (11I)
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 ["+"; "-"; "*"; "**"] [8L; 3L; 4L; 5L; 2L] ((-89I))
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 ["+"; "//"; "*"; "**"] [2L; 3L; 3L; 5L; 2L] (27I)
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 ["-"; "+"; "-"; "**"; "**"] [5L; 4L; 3L; 2L; 1L; 5L] (2I)
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 ["-"; "//"; "+"; "*"; "*"] [10L; 2L; 4L; 3L; 5L; 2L] (40I)
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 ["-"; "+"; "*"; "**"; "*"] [5L; 3L; 2L; 2L; 2L; 2L] (18I)
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 ["**"; "**"; "//"] [9L; 2L; 6L; 4L] (2947546144434645792880218215353129666419552898068960277274240I)
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 ["//"; "+"; "//"] [1L; 4L; 3L; 4L] (0I)
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 ["+"; "-"; "*"; "**"; "+"] [2L; 2L; 3L; 4L; 5L; 2L] ((-3066I))
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 ["*"; "*"; "-"] [10L; 5L; 10L; 2L] (498I)
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 ["-"; "//"; "-"] [2L; 3L; 6L; 2L] (0I)
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 ["-"; "+"; "**"; "**"] [5L; 3L; 3L; 2L; 1L] (11I)
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 ["+"; "+"; "//"] [6L; 4L; 3L; 8L] (10I)
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 ["//"; "+"; "//"] [8L; 4L; 3L; 4L] (2I)
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 ["**"; "//"] [9L; 5L; 4L] (14762I)
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 ["**"; "+"; "-"] [4L; 2L; 0L; 4L] (12I)
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 ["*"; "-"; "**"] [10L; 5L; 2L; 6L] ((-14I))
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 ["-"; "+"; "**"] [10L; 3L; 3L; 2L] (16I)
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 ["**"; "+"; "//"] [8L; 5L; 4L; 8L] (32768I)
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 ["**"; "+"; "-"] [2L; 2L; 2L; 4L] (2I)
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 ["*"; "**"; "//"; "-"] [10L; 5L; 3L; 3L; 2L] (414I)
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 ["-"; "//"; "+"; "//"; "*"; "*"] [10L; 2L; 4L; 3L; 5L; 2L; 4L] (10I)
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 ["**"; "+"; "-"] [0L; 2L; 1L; 4L] ((-3I))
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 ["-"; "//"; "-"] [1L; 5L; 3L; 2L] ((-2I))
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 ["//"; "-"] [1L; 5L; 3L] ((-3I))
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 ["-"; "-"; "//"] [1L; 5L; 3L; 2L] ((-5I))
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 ["//"; "+"; "*"; "**"] [5L; 3L; 3L; 2L; 2L] (13I)
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 ["**"; "+"; "-"] [2L; 8L; 2L; 4L] (254I)
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 ["*"; "//"; "+"] [2L; 5L; 8L; 6L] (7I)
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 ["-"; "+"; "**"] [5L; 3L; 2L; 3L] (10I)
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 ["*"; "-"] [10L; 5L; 2L] (48I)
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 ["-"; "+"; "*"; "**"; "*"] [5L; 3L; 2L; 2L; 2L; 4L] (34I)
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 ["**"; "+"; "-"] [3L; 2L; 0L; 5L] (4I)
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 ["*"; "*"] [9L; 10L; 3L] (270I)
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 ["//"; "+"] [4L; 3L; 4L] (5I)
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 ["-"; "+"; "*"; "**"] [8L; 4L; 2L; 1L; 2L] (6I)
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 ["*"; "-"; "*"; "*"; "-"] [10L; 5L; 3L; 2L; 5L; 3L] (17I)
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 ["*"; "//"] [2L; 3L; 8L] (0I)
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 ["**"; "//"; "//"] [5L; 4L; 8L; 4L] (19I)
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 ["+"; "-"; "*"; "//"] [3L; 2L; 3L; 4L; 7L] (4I)
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 ["*"; "-"; "-"; "*"] [10L; 5L; 3L; 2L; 5L] (37I)
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 ["-"; "+"; "-"; "**"; "**"; "+"] [5L; 4L; 3L; 2L; 1L; 5L; 2L] (4I)
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 ["*"; "*"; "-"; "*"] [10L; 10L; 5L; 10L; 2L] (480I)
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 ["//"; "+"; "//"; "//"] [8L; 4L; 3L; 4L; 4L] (2I)
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 ["-"; "+"; "**"; "**"] [5L; 3L; 10L; 2L; 1L] (102I)
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 ["**"; "+"; "-"] [3L; 1L; 1L; 4L] (0I)
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 ["**"; "+"; "-"; "+"] [2L; 2L; 2L; 4L; 2L] (4I)
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 ["*"; "+"; "-"] [10L; 4L; 3L; 2L] (41I)
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 ["*"; "+"; "//"] [2L; 3L; 8L; 3L] (8I)
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 ["+"; "-"; "*"; "*"] [2L; 3L; 4L; 5L; 10L] ((-195I))
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 ["+"; "-"; "*"; "//"] [10L; 5L; 2L; 3L; 9L] (15I)
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 ["*"; "**"; "-"; "//"] [5L; 2L; 7L; 10L; 3L] (637I)
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 ["**"; "-"; "//"; "+"; "*"] [2L; 3L; 4L; 5L; 6L; 7L] (50I)
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 ["//"; "-"; "*"; "**"; "+"] [10L; 3L; 5L; 2L; 7L; 1L] ((-636I))
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 ["*"; "*"; "-"; "**"; "//"; "+"] [2L; 4L; 5L; 2L; 10L; 3L; 8L] ((-293I))
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 ["//"; "**"; "-"; "+"] [7L; 5L; 3L; 9L; 2L] ((-7I))
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 ["*"; "+"; "//"; "-"; "**"] [9L; 3L; 8L; 2L; 10L; 7L] ((-9999969I))
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 ["**"; "//"; "-"; "*"; "+"] [3L; 4L; 5L; 6L; 7L; 8L] ((-18I))
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 ["+"; "-"; "//"; "*"; "**"] [10L; 5L; 2L; 4L; 3L; 8L] (15I)
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 ["-"; "//"; "*"; "**"; "+"] [7L; 8L; 3L; 10L; 2L; 4L] ((-189I))
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 ["-"; "//"; "*"; "**"; "+"] [7L; 8L; 3L; 8L; 2L; 4L] ((-117I))
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 ["//"; "-"; "*"; "**"; "+"] [10L; 3L; 6L; 2L; 7L; 2L] ((-763I))
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 ["//"; "**"; "-"; "+"] [7L; 5L; 3L; 9L; 9L] (0I)
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 ["//"; "-"; "*"; "**"; "+"] [10L; 2L; 6L; 2L; 7L; 2L] ((-761I))
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 ["//"; "-"; "*"; "**"; "+"] [10L; 6L; 2L; 7L; 2L; 6L] ((-91I))
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 ["//"; "-"; "**"; "+"] [10L; 6L; 2L; 7L; 2L] ((-125I))
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 ["//"; "-"; "**"; "+"] [10L; 6L; 2L; 6L; 2L] ((-61I))
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 ["*"; "+"; "//"; "-"; "**"] [9L; 3L; 8L; 2L; 10L; 2L] ((-69I))
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 ["**"; "//"; "-"; "*"; "+"] [3L; 4L; 3L; 6L; 7L; 8L] ((-7I))
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 ["-"; "//"; "*"; "**"; "+"] [9L; 8L; 3L; 8L; 2L; 4L] ((-115I))
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 ["+"; "-"; "//"; "*"; "**"] [10L; 5L; 1L; 4L; 3L; 8L] (15I)
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 ["//"; "-"; "*"; "**"] [10L; 3L; 2L; 7L; 2L] ((-95I))
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 ["//"; "**"; "-"; "+"] [4L; 5L; 3L; 9L; 9L] (0I)
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 ["*"; "+"; "//"; "-"; "**"] [9L; 3L; 8L; 2L; 10L; 6L] ((-999969I))
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 ["//"; "-"; "*"; "//"] [10L; 3L; 2L; 7L; 2L] ((-4I))
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 ["*"; "+"; "//"; "-"; "**"] [2L; 3L; 8L; 2L; 10L; 2L] ((-90I))
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 ["//"; "**"; "-"; "+"] [7L; 5L; 9L; 3L; 9L] (6I)
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 ["-"; "//"; "+"; "**"; "+"] [7L; 8L; 3L; 8L; 2L; 4L] (73I)
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 ["+"; "-"; "//"; "*"; "**"] [10L; 5L; 1L; 4L; 6L; 8L] (15I)
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 ["**"; "-"; "//"; "+"; "*"] [2L; 3L; 2L; 5L; 6L; 7L] (50I)
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 ["+"; "-"; "//"; "*"; "**"] [10L; 5L; 2L; 4L; 3L; 7L] (15I)
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 ["*"; "+"; "//"; "-"; "**"; "*"] [9L; 3L; 8L; 2L; 10L; 6L; 9L] ((-8999969I))
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 ["//"; "**"; "-"; "+"; "+"] [7L; 5L; 4L; 9L; 3L; 9L] (3I)
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 ["//"; "-"; "*"; "**"; "+"] [10L; 6L; 2L; 2L; 6L; 10L] ((-117I))
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 ["**"; "-"; "//"; "+"; "*"] [2L; 3L; 2L; 5L; 6L; 6L] (44I)
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 ["*"; "+"; "//"; "-"; "**"] [9L; 3L; 8L; 1L; 10L; 6L] ((-999965I))
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 ["//"; "-"; "*"; "**"; "+"] [10L; 2L; 6L; 2L; 5L; 2L] ((-185I))
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 ["//"; "**"; "-"; "+"] [2L; 5L; 9L; 3L; 9L] (6I)
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 ["-"; "//"; "+"; "**"; "-"] [7L; 8L; 3L; 8L; 2L; 4L] (65I)
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 ["-"; "**"; "*"; "**"; "+"] [9L; 8L; 3L; 8L; 2L; 4L] ((-32755I))
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 ["+"; "-"; "*"; "**"; "-"] [10L; 5L; 1L; 4L; 3L; 8L] ((-57I))
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 ["-"; "//"; "*"; "**"; "+"] [7L; 8L; 8L; 10L; 2L; 4L] ((-89I))
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 ["//"; "-"; "**"; "//"] [10L; 3L; 2L; 7L; 2L] ((-61I))
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 ["+"; "-"; "//"; "*"; "**"] [3L; 5L; 1L; 4L; 6L; 8L] (8I)
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 ["-"; "//"; "*"; "**"; "**"] [7L; 8L; 3L; 8L; 2L; 4L] ((-562949953421305I))
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 ["**"; "//"; "-"; "**"; "+"] [3L; 4L; 3L; 6L; 7L; 8L] ((-279901I))
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 ["*"; "+"; "//"; "-"; "**"] [9L; 3L; 8L; 6L; 10L; 7L] ((-9999972I))
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 ["**"; "-"; "//"; "*"; "*"] [2L; 3L; 8L; 5L; 6L; 6L] ((-28I))
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 ["**"; "-"; "+"] [7L; 9L; 3L; 9L] (40353613I)
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 ["**"; "**"; "-"; "+"; "+"] [7L; 5L; 4L; 9L; 3L; 9L] (1535589058228964592278097181151415909200385800452495618150720642558740272322299488400821914700875797183165562794910089618874549353298389638535468977632311792677723234363039812929990798224753440087824188191010805346435998749996092640979530974424855611373502186548925391038652857840156250967512563069982941255640478823554939640561443613796856865588141056286824186637033949488464663290280364476539987909480558828315138852768523111975503843351865420654483184799794043499337516602578703543161331291559200663108824166410988611631420810I)
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 ["**"; "-"; "//"; "+"; "*"] [2L; 3L; 5L; 5L; 6L; 8L] (55I)
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 ["-"; "*"; "+"] [5L; 9L; 3L; 9L] ((-13I))
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 ["**"; "-"; "//"; "+"; "**"] [2L; 3L; 4L; 5L; 6L; 7L] (279944I)
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 ["**"; "-"; "//"; "+"; "*"] [2L; 3L; 1L; 5L; 6L; 6L] (44I)
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 ["-"; "//"; "*"; "**"; "+"] [8L; 8L; 10L; 1L; 2L; 4L] (12I)
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 ["//"; "**"; "-"; "+"] [10L; 7L; 3L; 9L; 9L] (0I)
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 ["**"; "-"; "//"; "+"; "*"] [2L; 3L; 1L; 9L; 6L; 6L] (44I)
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 ["*"; "-"; "**"; "//"] [10L; 3L; 2L; 7L; 2L] ((-34I))
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 ["**"; "-"; "+"] [7L; 4L; 3L; 9L] (2407I)
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 ["//"; "-"; "*"; "**"; "+"] [10L; 5L; 6L; 2L; 7L; 2L] ((-764I))
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 ["//"; "**"; "-"; "+"; "+"] [7L; 5L; 4L; 9L; 3L; 3L] ((-3I))
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 ["//"; "-"; "+"; "//"] [10L; 3L; 2L; 7L; 2L] (4I)
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 ["-"; "//"; "*"; "**"; "+"] [8L; 7L; 10L; 1L; 2L; 4L] (12I)
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 ["+"; "-"; "//"; "-"; "**"] [3L; 5L; 1L; 4L; 6L; 8L] ((-1679608I))
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 ["//"; "**"; "-"; "+"] [7L; 4L; 9L; 3L; 9L] (6I)
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 ["-"; "+"; "*"; "**"; "+"] [7L; 8L; 3L; 8L; 2L; 4L] (195I)
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 ["+"; "-"; "//"; "-"; "**"] [3L; 5L; 1L; 4L; 6L; 2L] ((-28I))
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 ["**"; "-"; "*"; "//"; "+"; "*"] [2L; 3L; 1L; 5L; 6L; 6L; 6L] (44I)
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 ["//"; "**"; "-"; "+"; "+"] [7L; 5L; 4L; 10L; 3L; 9L] (2I)
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 ["-"; "-"; "*"; "**"; "+"] [7L; 8L; 8L; 10L; 2L; 4L] ((-797I))
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 ["**"; "-"; "//"; "+"; "**"] [2L; 9L; 4L; 5L; 6L; 7L] (280448I)
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 ["+"; "-"; "//"; "-"; "**"] [3L; 5L; 1L; 4L; 6L; 5L] ((-7768I))
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 ["**"; "-"; "+"] [7L; 2L; 9L; 3L] (43I)
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 ["**"; "-"; "+"] [7L; 9L; 10L; 9L] (40353606I)
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 ["**"; "//"; "-"; "*"; "+"] [3L; 4L; 2L; 6L; 7L; 8L] (6I)
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 ["**"; "-"; "//"; "+"; "*"] [2L; 3L; 3L; 5L; 6L; 5L] (38I)
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 ["+"; "-"; "//"; "*"] [10L; 2L; 4L; 3L; 8L] (4I)
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 ["//"; "-"; "**"; "**"; "+"] [10L; 6L; 2L; 7L; 2L; 6L] ((-562949953421305I))
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 ["-"; "//"; "*"; "**"; "+"] [7L; 8L; 8L; 9L; 2L; 4L] ((-70I))
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 ["-"; "-"; "*"; "**"; "+"] [10L; 6L; 2L; 2L; 6L; 10L] ((-114I))
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 ["**"; "-"; "+"] [7L; 2L; 3L; 3L] (49I)
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 ["**"; "-"; "+"] [7L; 2L; 3L; 9L] (55I)
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 ["-"; "//"; "*"; "**"; "+"] [7L; 9L; 8L; 10L; 2L; 4L] ((-89I))
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 ["-"; "//"; "*"; "**"; "+"] [7L; 8L; 3L; 7L; 8L; 4L] ((-11529591I))
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 ["+"; "-"; "//"; "-"; "**"] [3L; 1L; 1L; 4L; 6L; 8L] ((-1679612I))
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 ["+"; "-"; "//"; "-"; "**"] [6L; 3L; 1L; 4L; 6L; 8L] ((-1679607I))
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 ["*"; "**"; "-"; "//"] [5L; 2L; 7L; 10L; 1L] (630I)
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 ["*"; "**"; "-"; "*"] [3L; 2L; 7L; 10L; 3L] (354I)
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 ["-"; "//"; "*"; "*"; "+"] [7L; 8L; 3L; 8L; 2L; 4L] ((-21I))
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 ["*"; "**"; "-"; "//"] [3L; 2L; 7L; 10L; 3L] (381I)
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 ["*"; "+"; "//"; "-"; "**"; "-"] [9L; 3L; 8L; 2L; 10L; 6L; 10L] ((-999979I))
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 ["**"; "-"; "//"; "+"; "*"] [2L; 3L; 4L; 4L; 6L; 7L] (49I)
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 ["-"; "//"; "*"; "**"; "+"; "+"] [7L; 8L; 8L; 9L; 2L; 4L; 2L] ((-68I))
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 ["-"; "//"; "*"; "**"; "+"] [7L; 8L; 2L; 7L; 8L; 4L] ((-23059193I))
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 ["//"; "-"; "*"; "**"; "+"] [10L; 6L; 6L; 7L; 2L; 6L] ((-287I))
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 ["//"; "+"; "*"; "//"] [10L; 3L; 2L; 7L; 2L] (10I)
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 ["*"; "*"; "-"; "**"; "//"; "+"] [2L; 4L; 5L; 2L; 10L; 3L; 10L] ((-291I))
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 ["**"; "-"; "//"; "+"; "*"] [2L; 3L; 4L; 5L; 6L; 1L] (14I)
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 ["+"; "-"; "*"; "+"; "*"] [2L; 3L; 1L; 5L; 6L; 6L] (36I)
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 ["-"; "//"; "+"; "**"; "+"] [7L; 4L; 8L; 3L; 2L; 4L] (20I)
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 ["//"; "**"; "-"; "+"] [7L; 5L; 9L; 3L; 7L] (4I)
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 ["**"; "-"; "**"; "//"] [10L; 3L; 2L; 7L; 2L] (936I)
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 ["*"; "+"; "//"; "-"; "**"] [9L; 3L; 7L; 2L; 10L; 7L] ((-9999970I))
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 ["**"; "-"; "//"; "+"; "*"] [9L; 3L; 3L; 5L; 6L; 5L] (759I)
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 ["*"; "**"; "-"; "//"; "*"] [5L; 2L; 7L; 10L; 1L; 5L] (590I)
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 ["//"; "**"; "-"; "+"; "+"] [4L; 10L; 3L; 10L; 9L; 9L] (8I)
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 ["//"; "-"; "*"; "**"; "+"] [10L; 6L; 2L; 6L; 2L; 6L] ((-65I))
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 ["*"; "+"; "//"; "-"; "*"] [9L; 3L; 8L; 2L; 10L; 6L] ((-29I))
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 ["*"; "+"; "//"; "-"; "*"] [10L; 3L; 8L; 2L; 10L; 6L] ((-26I))
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 ["//"; "-"; "*"; "**"; "+"] [10L; 5L; 2L; 6L; 2L; 6L] ((-64I))
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 ["**"; "-"; "+"; "+"] [7L; 2L; 6L; 3L; 3L] (49I)
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 ["**"; "-"; "*"; "//"; "+"; "*"] [2L; 3L; 1L; 5L; 1L; 6L; 6L] (39I)
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 ["//"; "-"; "*"; "**"; "-"] [10L; 6L; 2L; 6L; 2L; 6L] ((-77I))
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 ["*"; "-"; "**"; "//"] [10L; 3L; 2L; 2L; 7L] (30I)
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 ["+"; "-"; "//"; "*"] [10L; 2L; 4L; 3L; 7L] (5I)
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 ["**"; "//"; "-"; "*"; "+"] [4L; 9L; 5L; 6L; 7L; 8L] (52394I)
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 ["-"; "**"; "//"; "*"; "**"; "+"] [9L; 8L; 8L; 10L; 2L; 4L; 2L] ((-26843525I))
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 ["**"; "-"; "+"] [7L; 2L; 9L; 2L] (42I)
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 ["*"; "+"; "//"; "-"; "**"] [9L; 4L; 8L; 2L; 10L; 7L] ((-9999960I))
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 ["//"; "-"; "**"; "**"; "+"] [10L; 6L; 6L; 7L; 2L; 6L] ((-134713546244127343440523266742756048889I))
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 ["-"; "*"; "+"] [4L; 9L; 3L; 9L] ((-14I))
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 ["+"; "-"; "*"; "**"] [3L; 0L; 4L; 6L; 8L] ((-6718461I))
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 ["//"; "-"; "**"; "**"; "+"] [10L; 5L; 2L; 6L; 2L; 6L] ((-68719476728I))
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 ["//"; "-"; "**"; "-"; "**"; "+"] [10L; 5L; 2L; 6L; 2L; 6L; 2L] ((-124I))
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 ["**"; "-"; "//"; "**"; "*"] [2L; 3L; 3L; 5L; 6L; 5L] (8I)
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 ["+"; "-"; "*"; "**"; "-"; "*"] [10L; 5L; 1L; 4L; 3L; 8L; 1L] ((-57I))
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 ["**"; "-"; "//"; "+"; "*"] [2L; 3L; 2L; 1L; 6L; 6L] (42I)
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 ["*"; "+"; "**"; "-"; "**"] [9L; 3L; 8L; 1L; 10L; 6L] ((-999965I))
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 ["-"; "-"; "*"; "**"; "+"] [7L; 8L; 8L; 10L; 2L; 3L] ((-798I))
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 ["+"; "-"; "//"; "*"; "**"] [10L; 5L; 1L; 4L; 6L; 4L] (15I)
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 ["+"; "-"; "//"; "*"] [10L; 2L; 4L; 3L; 6L] (6I)
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 ["+"; "-"; "//"; "**"; "**"] [10L; 5L; 1L; 4L; 6L; 4L] (15I)
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 ["//"; "**"; "-"; "+"] [7L; 4L; 8L; 3L; 9L] (6I)
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 ["+"; "-"; "//"; "-"; "**"] [6L; 3L; 6L; 4L; 6L; 8L] ((-1679608I))
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 ["**"; "-"; "*"; "//"; "+"; "*"] [9L; 8L; 1L; 5L; 1L; 6L; 6L] (43046752I)
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 ["-"; "//"; "*"; "**"; "+"] [7L; 9L; 8L; 5L; 2L; 4L] ((-14I))
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 ["//"; "-"; "*"; "**"; "+"] [10L; 6L; 2L; 6L; 6L; 6L] ((-93305I))
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 ["**"; "-"; "//"; "+"; "*"] [9L; 3L; 4L; 5L; 6L; 5L] (759I)
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 ["**"; "-"; "//"; "+"; "*"; "//"] [4L; 9L; 3L; 3L; 5L; 6L; 5L] (262149I)
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 ["-"; "*"; "//"; "+"; "*"; "+"] [2L; 3L; 1L; 5L; 1L; 6L; 6L] (14I)
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 ["//"; "-"; "**"; "**"; "+"] [10L; 5L; 2L; 6L; 5L; 6L] ((-6445346696680782825416437566319089761637456833974531730775458184543286320283182271444696724454069038956845710516853679227391906314472525473605972032157139977579072274536639042609188424239239011508754703739045777656878358529704649968917973772632631547265108988673564340565414669050754107189934461209359173088009071057292182048207055511944321957631107582320769550273817437365425803616634744589768847406628195780833926069430597165954369780522749285621845574781238594256186903953861153303176896441658392575817676370529865789050949704491623251289858656430590799403111474069343311174729961703149302039829967343109506430902163853126226846299671207209843652715121060627707645328639969804594146255823707056928018553927401598448910817392258793829504109367951024355751777080090056862622346984774560976587957623743128115238602925503404340670688575287144521945780599246393041899381575385263083503362455788956808838972800128620297652599730863633054050090438583180834251017752933687059429621385942712776463461594548300808143636567774713596681273497730387423509577668208089024251510674662122432632162869668108587058231036051993177423888135796654318656178668928424648058848051792220086073932556880870287189856073831047955963229398581324101323231362238407743525921216178639759630863960474226981963192351867081978762519381048511502895225154417828433592413836524655836904676713984307823406569179981579147603605719854256521058621172913948212219490172881402521647067562490605538691785584359655383060639443319770538511630392607795855994239188562237591045172170524539916695587989171729234704669970852272933351060812646600238269804791572041061062461501928875344312783778465424827106948266395029882306697236807403393332813731759903371014973752286918973141942533857198916273437430179121966082098941430795643158448995160865252058185826864343164378893117772507107917168573251826491158682856722917102178012299493421142371212159974260697253467269858681739347420919886568774232587558428240114023772479534302834747399213924450634124374545524650721640211344540206968297272857957795161297483376612398654165419198925254600296174534137660467989108971096878378794687024368407062086940073182226762346459197778455449068509159527946121272321674354542956701803601978142689835979192731607207241265008765090796874283616201190465057777089656747003063774051497042738027862183211104731128I))
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 ["//"; "-"; "*"; "*"; "+"] [10L; 5L; 6L; 2L; 7L; 2L] ((-80I))
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 ["**"; "-"; "//"; "-"; "+"; "*"] [9L; 3L; 4L; 5L; 6L; 5L; 6L] (753I)
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 ["//"; "**"; "-"; "+"] [7L; 5L; 2L; 9L; 2L] ((-7I))
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 ["*"; "+"; "//"; "-"; "**"] [9L; 4L; 9L; 2L; 10L; 7L] ((-9999960I))
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 ["//"; "*"; "**"; "+"; "**"] [7L; 8L; 3L; 10L; 2L; 4L] (16I)
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 ["-"; "-"; "*"; "**"; "+"] [8L; 8L; 8L; 10L; 2L; 3L] ((-797I))
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 ["+"; "-"; "*"; "**"; "*"; "-"] [10L; 5L; 1L; 4L; 3L; 8L; 3L] ((-500I))
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 ["**"; "-"; "+"; "+"] [7L; 5L; 9L; 3L; 9L] (16810I)
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 ["**"; "-"; "//"; "**"; "//"] [2L; 3L; 3L; 5L; 6L; 5L] (8I)
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 ["**"; "-"; "*"; "+"] [4L; 3L; 6L; 7L; 8L] (30I)
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 ["+"; "//"; "*"; "**"] [10L; 5L; 3L; 4L; 3L] (74I)
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 ["**"; "-"; "//"; "+"; "*"] [2L; 3L; 4L; 4L; 7L; 7L] (56I)
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 ["*"; "+"; "//"; "-"; "*"] [9L; 10L; 8L; 2L; 10L; 6L] (34I)
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 ["//"; "-"; "**"; "//"] [10L; 3L; 2L; 7L; 3L] ((-39I))
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 ["**"; "//"; "*"; "**"; "+"] [7L; 9L; 8L; 10L; 2L; 4L] (504420004I)
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 ["**"; "-"; "//"; "**"; "//"] [2L; 2L; 3L; 5L; 6L; 5L] (4I)
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 ["-"; "//"; "+"; "**"; "-"] [7L; 8L; 3L; 8L; 3L; 4L] (513I)
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 ["-"; "**"; "*"; "**"; "*"] [9L; 8L; 3L; 8L; 2L; 4L] ((-131063I))
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 ["+"; "-"; "//"; "-"; "**"] [6L; 3L; 0L; 4L; 6L; 8L] ((-1679607I))
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 ["-"; "//"; "*"; "//"; "+"] [7L; 8L; 3L; 8L; 2L; 4L] (3I)
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 ["//"; "**"; "-"; "+"] [2L; 5L; 10L; 3L; 9L] (6I)
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 ["**"; "-"; "*"; "+"] [4L; 3L; 6L; 7L; 5L] (27I)
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 ["*"; "+"; "//"; "-"; "*"] [9L; 10L; 10L; 2L; 10L; 6L] (35I)
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 ["*"; "*"; "-"; "**"; "//"; "+"; "//"] [9L; 2L; 4L; 5L; 2L; 10L; 3L; 10L] (70I)
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 ["//"; "-"; "*"; "**"; "+"; "+"] [10L; 6L; 9L; 2L; 2L; 6L; 10L] ((-19I))
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 ["*"; "+"; "//"; "-"; "*"; "//"] [9L; 10L; 10L; 2L; 10L; 2L; 9L] (93I)
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 ["//"; "-"; "*"; "+"; "+"] [10L; 5L; 6L; 2L; 7L; 2L] ((-1I))
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 ["**"; "-"; "//"; "+"; "*"] [2L; 3L; 1L; 1L; 5L; 6L] (37I)
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 ["-"; "//"; "*"; "**"; "+"] [7L; 8L; 8L; 10L; 2L; 0L] ((-93I))
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 ["**"; "-"; "//"; "+"; "**"] [2L; 3L; 4L; 5L; 0L; 7L] (8I)
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 ["-"; "//"; "+"; "**"; "-"] [7L; 8L; 3L; 9L; 2L; 4L] (82I)
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 ["**"; "**"; "-"; "+"; "+"] [7L; 3L; 4L; 9L; 3L; 9L] (283753509180010707824461062763116716606126555757084586223347181136010I)
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 ["**"; "-"; "//"; "*"; "*"] [2L; 3L; 8L; 4L; 6L; 6L] ((-64I))
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 ["//"; "-"; "**"; "+"] [10L; 6L; 2L; 2L; 6L] (3I)
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 ["-"; "//"; "+"; "**"; "*"] [7L; 8L; 3L; 8L; 2L; 4L] (261I)
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 ["-"; "//"; "*"; "**"; "+"] [7L; 8L; 3L; 8L; 7L; 4L] ((-4194293I))
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 ["+"] [5L; 10L] (15I)
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 ["+"; "*"; "-"] [0L; 0L; 0L; 0L] (0I)
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 ["//"; "-"; "*"; "**"; "+"; "**"] [10L; 3L; 5L; 2L; 7L; 1L; 3L] ((-636I))
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 ["//"; "-"; "*"; "**"; "+"] [10L; 3L; 7L; 5L; 7L; 1L] ((-546871I))
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 ["//"; "-"; "*"; "**"; "+"; "**"] [10L; 3L; 5L; 2L; 4L; 1L; 3L] ((-76I))
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 ["+"; "-"; "*"; "//"] [1L; 5L; 2L; 3L; 9L] (6I)
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 ["*"; "-"; "**"; "//"; "+"; "//"] [2L; 4L; 5L; 2L; 10L; 3L; 8L] (6I)
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 ["//"; "-"; "*"; "*"; "+"] [10L; 3L; 5L; 2L; 7L; 1L] ((-66I))
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 ["**"; "*"; "*"; "-"; "//"; "+"] [2L; 4L; 5L; 2L; 10L; 3L; 8L] (165I)
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 ["//"; "-"; "*"; "*"] [10L; 3L; 5L; 2L; 1L] ((-7I))
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 ["//"; "-"; "*"; "**"; "+"; "**"] [10L; 4L; 5L; 2L; 4L; 1L; 7L] ((-77I))
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 ["//"; "**"; "-"; "+"] [7L; 5L; 4L; 9L; 2L] ((-7I))
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 ["//"; "**"; "-"; "+"] [7L; 4L; 4L; 9L; 2L] ((-7I))
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 ["**"; "*"; "*"; "-"; "//"; "//"] [2L; 4L; 5L; 2L; 10L; 3L; 8L] (160I)
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 ["*"; "**"; "-"; "//"] [5L; 1L; 7L; 10L; 2L] (0I)
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 ["+"; "-"; "//"; "*"; "**"] [10L; 5L; 1L; 4L; 3L; 7L] (15I)
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 ["//"; "**"; "-"; "+"] [1L; 5L; 4L; 9L; 2L] ((-7I))
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 ["//"; "-"; "*"; "*"] [8L; 3L; 5L; 8L; 1L] ((-38I))
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 ["*"; "**"; "+"] [2L; 7L; 10L; 3L] (564950501I)
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 ["*"; "*"; "-"; "**"; "//"; "+"] [2L; 4L; 5L; 2L; 10L; 7L; 8L] ((-98I))
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 ["*"; "**"; "-"; "*"; "//"] [11L; 5L; 2L; 7L; 10L; 3L] (252I)
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 ["*"; "**"; "-"; "*"; "//"; "//"] [11L; 5L; 2L; 6L; 7L; 10L; 3L] (274I)
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 ["//"; "-"; "*"; "**"; "+"; "+"] [10L; 3L; 7L; 5L; 7L; 9L; 1L] ((-546862I))
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 ["+"; "-"; "*"; "//"] [1L; 5L; 3L; 3L; 9L] (5I)
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 ["+"; "-"; "//"; "*"; "**"] [3L; 5L; 1L; 4L; 3L; 7L] (8I)
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 ["+"; "-"; "//"; "*"; "**"] [10L; 5L; 4L; 3L; 8L; 4L] ((-4081I))
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 ["//"; "**"; "-"; "-"] [1L; 5L; 4L; 9L; 2L] ((-11I))
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 ["*"; "**"; "-"; "*"; "//"] [11L; 5L; 2L; 6L; 7L; 10L] (271I)
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 ["//"; "+"; "**"; "+"] [7L; 5L; 4L; 9L; 2L] (262147I)
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 ["+"; "-"; "//"; "*"; "**"; "-"] [10L; 5L; 4L; 3L; 4L; 3L; 8L] ((-57I))
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 ["//"; "-"; "*"; "**"; "+"] [10L; 3L; 5L; 7L; 1L; 1L] ((-31I))
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 ["*"; "**"; "-"; "//"] [2L; 1L; 7L; 10L; 2L] ((-3I))
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 ["//"; "+"; "-"; "+"] [7L; 4L; 4L; 9L; 2L] ((-2I))
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 ["//"; "-"; "**"; "*"; "*"] [10L; 3L; 5L; 2L; 1L; 1L] ((-22I))
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 ["+"; "-"; "//"; "*"; "**"] [3L; 4L; 1L; 4L; 3L; 7L] (7I)
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 ["+"; "-"; "//"; "*"; "**"] [10L; 5L; 2L; 3L; 11L; 8L] (15I)
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 ["+"; "-"; "//"; "*"; "**"] [7L; 5L; 1L; 4L; 3L; 7L] (12I)
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 ["*"; "**"; "//"; "//"] [2L; 1L; 7L; 10L; 11L] (0I)
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 ["*"; "-"; "**"; "//"; "+"; "//"] [2L; 4L; 5L; 2L; 10L; 7L; 8L] (6I)
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 ["//"; "-"; "*"; "*"; "*"] [8L; 6L; 3L; 5L; 8L; 1L] ((-119I))
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 ["+"; "-"; "//"; "*"; "**"] [8L; 5L; 1L; 4L; 3L; 7L] (13I)
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 ["-"; "//"; "//"; "**"; "+"] [7L; 8L; 3L; 10L; 2L; 4L] (11I)
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 ["*"; "**"; "-"; "**"; "//"; "//"] [11L; 5L; 2L; 6L; 7L; 10L; 3L] ((-9056I))
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 ["//"; "-"; "**"; "*"; "*"] [10L; 3L; 1L; 5L; 2L; 1L] (1I)
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 ["+"; "-"; "*"; "//"] [7L; 5L; 3L; 3L; 9L] (11I)
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 ["//"; "**"; "-"; "-"] [1L; 8L; 4L; 9L; 2L] ((-11I))
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 ["//"; "-"; "*"; "*"; "*"] [8L; 10L; 3L; 5L; 8L; 1L] ((-120I))
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 ["//"; "**"; "-"; "-"] [7L; 4L; 4L; 9L; 2L] ((-11I))
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 ["//"; "-"; "*"; "**"; "+"; "**"] [10L; 3L; 5L; 2L; 6L; 1L; 3L] ((-316I))
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 ["//"; "-"; "*"; "**"; "+"; "**"] [10L; 3L; 5L; 2L; 4L; 1L; 5L] ((-76I))
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 ["**"; "*"; "*"; "-"; "//"; "-"] [2L; 4L; 5L; 2L; 10L; 3L; 8L] (149I)
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 ["//"; "-"; "**"; "*"; "*"; "**"] [10L; 9L; 3L; 5L; 2L; 1L; 1L] ((-485I))
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 ["**"; "*"; "*"; "-"; "//"; "//"] [2L; 4L; 2L; 10L; 3L; 8L; 4L] (320I)
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 ["//"; "**"; "-"; "-"] [7L; 4L; 7L; 9L; 2L] ((-11I))
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 ["*"; "**"; "-"; "**"; "//"; "//"; "-"] [11L; 5L; 2L; 6L; 7L; 10L; 3L; 10L] ((-9066I))
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 ["+"; "-"; "*"; "//"] [1L; 5L; 2L; 3L; 3L] (4I)
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 ["+"; "-"; "//"; "*"; "**"] [7L; 5L; 1L; 4L; 2L; 7L] (12I)
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 ["//"; "-"; "*"; "*"; "*"; "//"] [8L; 4L; 6L; 3L; 5L; 8L; 1L] ((-718I))
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 ["//"; "-"; "*"; "//"; "+"; "**"] [10L; 3L; 5L; 2L; 7L; 1L; 3L] (3I)
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 ["//"; "*"; "*"; "**"; "+"; "**"] [10L; 3L; 5L; 2L; 4L; 1L; 3L] (241I)
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 ["+"; "-"; "**"; "*"; "//"] [10L; 5L; 2L; 3L; 9L; 10L] (8I)
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 ["//"; "-"; "*"; "*"; "*"; "//"] [8L; 4L; 10L; 3L; 5L; 8L; 1L] ((-1198I))
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 ["//"; "**"; "-"; "+"] [7L; 4L; 3L; 9L; 2L] ((-7I))
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 ["//"; "-"; "*"; "**"; "//"; "**"] [10L; 3L; 5L; 2L; 7L; 1L; 3L] ((-637I))
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 ["//"; "+"; "**"; "+"; "//"] [7L; 5L; 4L; 9L; 2L; 9L] (262145I)
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 ["//"; "*"; "*"; "**"; "+"; "*"] [10L; 3L; 5L; 2L; 4L; 1L; 3L] (243I)
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 ["+"; "-"; "*"; "+"] [1L; 5L; 2L; 3L; 9L] (9I)
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 ["//"; "-"; "*"; "**"; "+"; "**"] [10L; 4L; 5L; 2L; 4L; 1L; 8L] ((-77I))
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 ["*"; "**"; "-"; "*"] [5L; 1L; 7L; 10L; 2L] ((-15I))
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 ["+"; "-"; "*"; "//"; "-"] [10L; 11L; 2L; 3L; 9L; 3L] (18I)
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 ["*"; "-"; "**"; "//"; "//"] [11L; 5L; 2L; 6L; 7L; 3L] (52I)
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 ["-"; "//"; "*"; "+"] [7L; 8L; 3L; 10L; 4L] ((-9I))
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 ["*"; "**"; "-"; "//"] [5L; 1L; 7L; 10L; 3L] (2I)
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 ["//"; "+"; "-"; "+"] [7L; 5L; 4L; 9L; 2L] ((-2I))
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 ["*"; "**"; "-"; "**"; "+"; "//"; "-"] [11L; 5L; 2L; 6L; 7L; 10L; 3L; 10L] ((-279668I))
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 ["**"; "**"; "-"; "*"] [4L; 1L; 7L; 10L; 2L] ((-16I))
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 ["**"; "//"; "-"; "*"; "*"; "+"] [10L; 3L; 5L; 2L; 7L; 1L; 7L] (193I)
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 ["//"; "-"; "*"; "*"; "*"; "//"] [8L; 10L; 3L; 5L; 8L; 1L; 1L] ((-120I))
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 ["+"; "-"; "//"; "**"; "**"] [3L; 5L; 1L; 4L; 3L; 7L] (8I)
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 ["*"; "**"; "-"; "**"; "+"; "//"; "-"] [11L; 5L; 2L; 4L; 7L; 10L; 3L; 10L] ((-16116I))
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 ["*"; "*"; "-"; "**"; "//"; "+"] [2L; 4L; 5L; 8L; 2L; 10L; 7L] (41I)
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 ["*"; "*"; "-"; "**"; "//"; "+"; "+"] [2L; 4L; 5L; 5L; 8L; 2L; 10L; 7L] ((-195255I))
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 ["*"; "*"; "*"; "**"; "+"; "**"] [10L; 3L; 5L; 2L; 4L; 1L; 3L] (2401I)
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 ["+"; "-"; "//"; "*"; "**"] [10L; 4L; 1L; 4L; 3L; 7L] (14I)
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 ["*"; "**"; "-"; "**"; "//"; "-"] [11L; 5L; 2L; 4L; 7L; 3L; 10L] ((-5196I))
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 ["//"; "**"; "*"; "**"; "+"; "**"] [10L; 4L; 5L; 2L; 4L; 1L; 8L] (1I)
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 ["+"; "-"; "//"; "*"; "**"] [10L; 5L; 2L; 4L; 4L; 8L] (15I)
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 ["**"; "*"; "-"; "*"; "+"] [3L; 4L; 5L; 6L; 7L; 8L] (371I)
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 ["+"; "-"; "*"; "//"; "-"] [10L; 11L; 2L; 3L; 3L; 3L] (16I)
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 ["*"; "**"; "-"; "//"] [2L; 4L; 7L; 10L; 2L] (32763I)
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 ["+"; "-"; "*"; "//"] [7L; 5L; 3L; 3L; 3L] (9I)
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 ["+"; "-"; "//"; "*"; "**"] [9L; 4L; 1L; 4L; 3L; 7L] (13I)
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 ["//"; "-"; "*"; "**"] [8L; 3L; 5L; 8L; 1L] ((-38I))
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 ["+"; "-"; "//"; "*"; "**"] [7L; 5L; 2L; 4L; 3L; 7L] (12I)
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 ["-"; "*"; "//"; "//"] [7L; 5L; 3L; 3L; 9L] (7I)
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 ["*"; "*"; "-"; "//"; "*"; "*"] [2L; 4L; 5L; 2L; 10L; 3L; 8L] (40I)
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 ["//"; "-"; "*"; "**"; "+"; "**"] [11L; 3L; 5L; 2L; 4L; 1L; 3L] ((-76I))
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 ["//"; "-"; "*"; "**"; "+"] [9L; 3L; 5L; 7L; 1L; 1L] ((-31I))
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 ["+"; "-"; "*"; "+"] [1L; 5L; 2L; 4L; 9L] (7I)
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 ["//"; "-"; "**"; "*"; "*"; "**"] [10L; 9L; 3L; 10L; 2L; 1L; 1L] ((-118097I))
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 ["+"; "-"; "**"; "*"; "**"] [10L; 5L; 1L; 4L; 3L; 8L] ((-6546I))
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 ["*"; "**"; "-"; "**"; "//"; "//"; "-"] [11L; 5L; 2L; 6L; 7L; 10L; 10L; 10L] ((-2534I))
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 ["*"; "*"; "-"; "**"; "//"; "+"] [2L; 4L; 5L; 8L; 3L; 10L; 7L] ((-4I))
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 ["*"; "//"; "-"; "*"; "*"; "+"] [10L; 3L; 5L; 2L; 7L; 1L; 7L] ((-1I))
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 ["//"; "*"; "*"; "**"; "+"; "**"] [4L; 3L; 5L; 2L; 4L; 1L; 3L] (81I)
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 ["//"; "-"; "*"; "**"; "+"; "+"] [10L; 3L; 7L; 5L; 5L; 9L; 1L] ((-21862I))
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 ["*"; "**"; "-"; "//"] [5L; 6L; 7L; 10L; 3L] (1399677I)
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 ["+"; "-"; "//"; "-"; "**"] [8L; 5L; 1L; 4L; 3L; 7L] ((-2174I))
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 ["//"; "-"; "*"; "**"; "+"] [10L; 3L; 5L; 7L; 6L; 1L] ((-588241I))
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 ["//"; "**"; "-"; "+"] [1L; 5L; 4L; 6L; 2L] ((-4I))
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 ["*"; "-"; "**"; "//"] [5L; 2L; 6L; 7L; 3L] ((-93302I))
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 ["+"; "-"; "//"; "*"; "**"] [10L; 4L; 8L; 4L; 3L; 7L] ((-4360I))
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 ["**"; "*"; "*"; "-"; "//"; "//"] [2L; 4L; 5L; 2L; 10L; 3L; 9L] (160I)
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 ["+"; "-"; "*"; "//"; "-"; "-"] [10L; 11L; 2L; 2L; 3L; 3L; 3L] (14I)
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 ["**"; "-"; "//"; "+"; "*"] [3L; 3L; 4L; 5L; 6L; 7L] (69I)
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 ["+"; "-"; "//"; "*"; "**"] [4L; 4L; 1L; 4L; 3L; 7L] (8I)
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 ["**"; "*"; "*"; "-"; "//"; "-"] [2L; 2L; 5L; 2L; 10L; 3L; 8L] (29I)
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 ["//"; "**"; "-"; "-"] [7L; 5L; 4L; 9L; 2L] ((-11I))
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 ["//"; "-"; "**"; "**"; "+"] [10L; 3L; 5L; 2L; 7L; 1L] ((-293873587705571876992184134305561419454666389193021880377187926569604314863681793212890621I))
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 ["-"; "//"; "*"; "+"] [6L; 8L; 3L; 10L; 4L] ((-10I))
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 ["//"; "**"; "-"; "-"; "//"] [7L; 4L; 4L; 9L; 2L; 9L] ((-9I))
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 ["*"; "**"; "*"; "-"; "**"; "//"; "//"; "-"] [11L; 5L; 2L; 6L; 7L; 10L; 3L; 8L; 10L] ((-11768162I))
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 ["//"; "**"; "-"; "+"] [1L; 5L; 11L; 6L; 2L] ((-4I))
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 ["//"; "**"; "*"; "*"] [10L; 3L; 5L; 2L; 1L] (0I)
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 ["//"; "-"; "*"; "**"; "+"; "**"] [8L; 3L; 5L; 2L; 7L; 1L; 3L] ((-637I))
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 ["//"; "-"; "*"; "*"] [10L; 1L; 5L; 2L; 1L] (0I)
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 ["//"; "-"; "*"; "//"; "+"; "**"] [10L; 3L; 5L; 1L; 7L; 1L; 3L] (4I)
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 ["//"; "**"; "*"; "*"] [10L; 3L; 5L; 6L; 1L] (0I)
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 ["+"; "-"; "//"; "*"; "**"] [7L; 5L; 5L; 4L; 3L; 7L] ((-2175I))
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 ["**"; "*"; "*"; "//"; "//"; "//"] [8L; 4L; 5L; 2L; 10L; 4L; 3L] (341I)
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 ["*"; "**"; "-"; "**"; "//"; "**"; "-"] [11L; 5L; 2L; 6L; 7L; 10L; 3L; 10L] ((-14I))
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 ["//"; "**"; "*"; "**"; "+"; "**"] [10L; 4L; 1L; 2L; 4L; 1L; 8L] (33I)
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 ["//"; "**"; "*"; "**"; "+"; "**"] [11L; 4L; 1L; 2L; 4L; 1L; 8L] (33I)
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 ["*"; "-"; "*"; "+"; "*"] [3L; 4L; 6L; 6L; 1L; 8L] ((-16I))
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 ["+"; "-"; "*"; "*"] [1L; 5L; 2L; 3L; 3L] ((-12I))
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 ["+"; "-"; "//"; "**"; "**"] [1L; 4L; 3L; 7L; 5L; 5L] (5I)
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 ["-"; "//"; "//"; "**"; "+"] [7L; 9L; 3L; 10L; 2L; 4L] (11I)
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 ["+"; "-"; "//"; "*"; "-"] [10L; 5L; 4L; 3L; 8L; 4L] (3I)
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 ["+"; "-"; "**"; "+"] [1L; 5L; 2L; 4L; 9L] ((-1I))
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 ["//"; "-"; "*"; "//"; "+"; "**"] [10L; 3L; 5L; 1L; 5L; 1L; 3L] (3I)
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 ["*"; "**"; "-"; "//"] [8L; 1L; 7L; 10L; 2L] (3I)
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 ["+"; "-"; "//"; "*"; "-"] [10L; 5L; 4L; 3L; 9L; 4L] (2I)
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 ["**"; "-"; "//"; "+"; "*"] [1L; 3L; 4L; 5L; 6L; 7L] (43I)
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 ["+"; "-"; "//"; "*"; "**"] [10L; 5L; 11L; 4L; 4L; 8L] ((-131057I))
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 ["//"; "*"; "*"; "**"; "+"; "**"; "+"] [10L; 3L; 5L; 2L; 4L; 1L; 3L; 5L] (246I)
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 ["*"; "**"; "-"; "//"] [5L; 1L; 7L; 10L; 1L] ((-5I))
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 ["//"; "-"; "**"; "-"; "*"; "*"; "**"] [10L; 9L; 3L; 5L; 2L; 1L; 1L; 10L] ((-244I))
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 ["*"; "**"; "-"; "*"; "//"] [11L; 5L; 2L; 6L; 7L; 11L] (272I)
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 ["*"; "*"; "*"; "**"; "+"; "**"] [11L; 3L; 5L; 2L; 4L; 1L; 3L] (2641I)
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 ["//"; "-"; "**"; "**"; "*"; "**"] [10L; 9L; 3L; 5L; 2L; 1L; 1L] ((-847288609442I))
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 ["//"; "-"; "*"; "**"; "+"] [10L; 3L; 5L; 6L; 6L; 1L] ((-233276I))
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 ["//"; "-"; "*"; "**"; "*"] [9L; 3L; 5L; 7L; 1L; 1L] ((-32I))
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 ["**"; "-"; "//"; "+"; "*"] [2L; 4L; 4L; 5L; 6L; 7L] (58I)
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 ["*"; "**"; "//"] [1L; 7L; 10L; 2L] (141237624I)
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 ["//"; "-"; "*"; "**"; "+"; "**"] [10L; 5L; 2L; 4L; 1L; 5L; 3L] (119I)
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 ["//"; "+"; "-"; "*"] [7L; 5L; 4L; 9L; 2L] ((-13I))
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 ["-"; "*"; "//"; "//"] [6L; 5L; 3L; 3L; 9L] (6I)
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 ["//"; "-"; "**"; "*"; "-"; "**"] [10L; 9L; 3L; 5L; 2L; 1L; 1L] ((-486I))
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 ["*"; "**"; "-"; "**"; "+"; "//"; "-"] [11L; 5L; 6L; 6L; 7L; 10L; 3L; 10L] ((-108068I))
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 ["*"; "**"; "-"; "//"] [5L; 1L; 7L; 10L; 7L] (4I)
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 ["*"; "-"; "*"; "+"; "-"] [3L; 4L; 6L; 6L; 1L; 8L] ((-31I))
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 ["**"; "**"; "-"; "//"] [5L; 1L; 7L; 10L; 3L] (2I)
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 ["//"; "-"; "*"; "**"; "+"; "**"] [5L; 3L; 5L; 2L; 6L; 1L; 3L] ((-318I))
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 ["//"; "*"; "*"; "**"; "+"; "**"] [4L; 3L; 5L; 3L; 4L; 1L; 3L] (406I)
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 ["-"; "*"; "-"; "*"; "+"] [3L; 4L; 5L; 6L; 7L; 8L] ((-51I))
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 ["+"; "-"; "*"; "//"] [10L; 5L; 3L; 3L; 9L] (14I)
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 ["-"; "//"; "+"] [8L; 3L; 10L; 4L] (12I)
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 ["*"; "**"; "//"; "*"] [2L; 1L; 7L; 10L; 11L] (0I)
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 ["//"; "-"; "*"; "**"; "+"] [10L; 3L; 5L; 6L; 6L; 3L] ((-233274I))
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 ["+"; "-"; "+"; "-"] [1L; 5L; 2L; 4L; 9L] ((-1I))
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 ["//"; "-"; "**"; "*"; "*"; "**"] [10L; 9L; 3L; 2L; 1L; 1L; 10L] ((-8I))
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 ["//"; "-"; "**"; "*"; "*"; "*"] [10L; 3L; 5L; 2L; 1L; 1L; 5L] ((-122I))
    printfn "ok 451 HEP_OK_TOKEN"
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
    printfn "OK"
    0
