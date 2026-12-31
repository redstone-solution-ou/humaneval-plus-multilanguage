module Test

open System
open Solution

let check (c: int) (x: Number) (y: Number) (z: Number) (expected: bool) : unit =
    let result = anyInt x y z
    if result <> expected then
        failwithf "case %d: anyInt (%A) (%A) (%A) returned %b, expected %b" c x y z result expected

let chunk0000 () =
    check 0 (Int (2L)) (Int (3L)) (Int (1L)) true
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 (Float (2.5)) (Int (2L)) (Int (3L)) false
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 (Float (1.5)) (Int (5L)) (Float (3.5)) false
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 (Int (2L)) (Int (6L)) (Int (2L)) false
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 (Int (4L)) (Int (2L)) (Int (2L)) true
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 (Float (2.2)) (Float (2.2)) (Float (2.2)) false
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 (Int ((-4L))) (Int (6L)) (Int (2L)) true
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 (Int (2L)) (Int (1L)) (Int (1L)) true
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 (Int (3L)) (Int (4L)) (Int (7L)) true
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 (Float (3.0)) (Int (4L)) (Int (7L)) false
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 (Int ((-1L))) (Int (8L)) (Int (7L)) true
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 (Int ((-2L))) (Int ((-2L))) (Int ((-4L))) true
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 (Int (0L)) (Int (0L)) (Int (0L)) true
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 (Int (1L)) (Int (1L)) (Int (1L)) false
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 (Int ((-3L))) (Int ((-4L))) (Int ((-7L))) true
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 (Int (50L)) (Int ((-20L))) (Int ((-30L))) false
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 (Int ((-5L))) (Int (10L)) (Int ((-5L))) false
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 (Int (7L)) (Int (1L)) (Int (8L)) true
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 (Int ((-2L))) (Int (5L)) (Int (7L)) true
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 (Int (4L)) (Int (5L)) (Int (9L)) true
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 (Int ((-2L))) (Int ((-1L))) (Int ((-4L))) false
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 (Int ((-5L))) (Int (8L)) (Int (10L)) false
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 (Int ((-2L))) (Int (1L)) (Int (7L)) false
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 (Int ((-5L))) (Int (8L)) (Int (8L)) false
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 (Int (7L)) (Int (11L)) (Int (11L)) false
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 (Int (50L)) (Int ((-19L))) (Int ((-30L))) false
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 (Int ((-3L))) (Int (8L)) (Int ((-3L))) false
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 (Int ((-5L))) (Int (50L)) (Int ((-4L))) false
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 (Int (8L)) (Int (7L)) (Int (8L)) false
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 (Int (6L)) (Int ((-30L))) (Int (10L)) false
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 (Int (6L)) (Int (10L)) (Int (6L)) false
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 (Int (6L)) (Int (6L)) (Int (6L)) false
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 (Int ((-3L))) (Int ((-4L))) (Int ((-6L))) false
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 (Int (6L)) (Int (7L)) (Int (7L)) false
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 (Int ((-3L))) (Int ((-4L))) (Int (9L)) false
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 (Int ((-5L))) (Int (10L)) (Int (10L)) false
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 (Int (5L)) (Int ((-4L))) (Int ((-7L))) false
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 (Int (8L)) (Int (10L)) (Int (6L)) false
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 (Int (10L)) (Int (6L)) (Int (6L)) false
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 (Int ((-20L))) (Int ((-5L))) (Int (10L)) false
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 (Int ((-1L))) (Int ((-4L))) (Int ((-7L))) false
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 (Int (0L)) (Int (10L)) (Int (0L)) false
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 (Int (10L)) (Int (8L)) (Int ((-19L))) false
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 (Int ((-1L))) (Int ((-4L))) (Int ((-1L))) false
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 (Int ((-5L))) (Int (50L)) (Int (50L)) false
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 (Int ((-20L))) (Int ((-4L))) (Int (10L)) false
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 (Int (0L)) (Int (10L)) (Int ((-5L))) false
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 (Int (6L)) (Int ((-6L))) (Int (6L)) false
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 (Int (7L)) (Int (5L)) (Int (11L)) false
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 (Int ((-4L))) (Int (49L)) (Int (50L)) false
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 (Int ((-1L))) (Int ((-30L))) (Int (7L)) false
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 (Int (8L)) (Int ((-30L))) (Int (8L)) false
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 (Int (5L)) (Int ((-5L))) (Int ((-7L))) false
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 (Int ((-2L))) (Int ((-1L))) (Int ((-31L))) false
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 (Int ((-4L))) (Int (50L)) (Int (10L)) false
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 (Int ((-5L))) (Int ((-3L))) (Int ((-3L))) false
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 (Int ((-1L))) (Int (9L)) (Int ((-5L))) false
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 (Int ((-4L))) (Int ((-2L))) (Int ((-4L))) false
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 (Int (50L)) (Int (50L)) (Int (10L)) false
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 (Int (5L)) (Int ((-19L))) (Int (10L)) false
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 (Int ((-2L))) (Int ((-30L))) (Int ((-30L))) false
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 (Int ((-5L))) (Int ((-20L))) (Int ((-5L))) false
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 (Int ((-4L))) (Int ((-7L))) (Int (50L)) false
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 (Int ((-5L))) (Int (4L)) (Int (4L)) false
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 (Int ((-20L))) (Int ((-4L))) (Int (9L)) false
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 (Int (11L)) (Int (11L)) (Int (10L)) false
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 (Int ((-22L))) (Int ((-4L))) (Int (10L)) false
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 (Int (50L)) (Int (50L)) (Int (11L)) false
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 (Int ((-2L))) (Int ((-4L))) (Int ((-2L))) true
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 (Int (4L)) (Int (6L)) (Int ((-4L))) false
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 (Int (50L)) (Int ((-30L))) (Int (49L)) false
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 (Int (6L)) (Int (5L)) (Int ((-6L))) false
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 (Int ((-4L))) (Int (4L)) (Int (51L)) false
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 (Int ((-4L))) (Int ((-4L))) (Int ((-6L))) false
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 (Int (8L)) (Int ((-30L))) (Int ((-19L))) false
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 (Int (5L)) (Int (51L)) (Int ((-3L))) false
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 (Int (7L)) (Int (10L)) (Int ((-5L))) false
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 (Int ((-5L))) (Int (6L)) (Int ((-4L))) false
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 (Int ((-30L))) (Int ((-30L))) (Int (49L)) false
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 (Int (50L)) (Int (11L)) (Int (11L)) false
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 (Int (5L)) (Int ((-19L))) (Int (9L)) false
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 (Int (5L)) (Int (3L)) (Int (4L)) false
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 (Int (9L)) (Int ((-5L))) (Int (10L)) false
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 (Int ((-4L))) (Int (9L)) (Int (1L)) false
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 (Int (7L)) (Int ((-5L))) (Int ((-5L))) false
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 (Int (50L)) (Int (49L)) (Int (49L)) false
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 (Int ((-7L))) (Int ((-3L))) (Int ((-4L))) true
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 (Int ((-31L))) (Int (1L)) (Int (7L)) false
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 (Int ((-4L))) (Int (49L)) (Int ((-6L))) false
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 (Int (10L)) (Int (10L)) (Int (6L)) false
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 (Int ((-4L))) (Int (11L)) (Int ((-22L))) false
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 (Int (5L)) (Int ((-4L))) (Int (10L)) false
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 (Int ((-31L))) (Int (10L)) (Int (6L)) false
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 (Int ((-5L))) (Int (4L)) (Int ((-5L))) false
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 (Int (6L)) (Int (4L)) (Int (6L)) false
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 (Int ((-30L))) (Int (49L)) (Int (49L)) false
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 (Int ((-1L))) (Int ((-31L))) (Int ((-1L))) false
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 (Int (12L)) (Int ((-29L))) (Int (6L)) false
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 (Int ((-7L))) (Int (50L)) (Int (11L)) false
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 (Int (6L)) (Int (11L)) (Int (11L)) false
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 (Int (1L)) (Int (0L)) (Int (1L)) true
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 (Int (5L)) (Int ((-3L))) (Int ((-20L))) false
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 (Int (10L)) (Int ((-20L))) (Int ((-5L))) false
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 (Int (5L)) (Int ((-4L))) (Int ((-8L))) false
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 (Int ((-4L))) (Int ((-8L))) (Int ((-7L))) false
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 (Int ((-4L))) (Int ((-20L))) (Int (50L)) false
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 (Int ((-3L))) (Int (9L)) (Int ((-3L))) false
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 (Int ((-5L))) (Int ((-3L))) (Int (10L)) false
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 (Int (3L)) (Int (6L)) (Int (3L)) true
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 (Int (7L)) (Int (12L)) (Int (12L)) false
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 (Int ((-5L))) (Int ((-3L))) (Int ((-2L))) true
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 (Int (100L)) (Int (200L)) (Int (300L)) true
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 (Int (10L)) (Int (10L)) (Int (20L)) true
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 (Int (2L)) (Int (2L)) (Int (2L)) false
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 (Int (1L)) (Int (2L)) (Int (3L)) true
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 (Int ((-10L))) (Int ((-15L))) (Int ((-25L))) true
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 (Int (100000L)) (Int ((-50000L))) (Int (50000L)) true
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 (Float (143.7)) (Int ((-20L))) (Float ((-123.7))) false
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 (Int ((-999999999L))) (Int (1000000000L)) (Int (1L)) true
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 (Int (0L)) (Int ((-1L))) (Int (0L)) false
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 (Int (1L)) (Int (2L)) (Int (2L)) false
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 (Int ((-1L))) (Int (10L)) (Int (0L)) false
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 (Int ((-1L))) (Int (9L)) (Int (0L)) false
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 (Int (100L)) (Int (9L)) (Int (298L)) false
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 (Int (1000000000L)) (Int ((-5L))) (Int (1000000000L)) false
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 (Int ((-1L))) (Int (1L)) (Int ((-1L))) false
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 (Int (10L)) (Int ((-10L))) (Int (20L)) true
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 (Int ((-1L))) (Int (9L)) (Int ((-1L))) false
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 (Int ((-4L))) (Int (1000000000L)) (Int ((-5L))) false
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 (Int (200L)) (Int (200L)) (Int (300L)) false
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 (Float ((-123.7))) (Float ((-123.7))) (Float ((-123.04588347134523))) false
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 (Int (1L)) (Int (1L)) (Int (3L)) false
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 (Int ((-20L))) (Float ((-123.04588347134523))) (Float ((-123.04588347134523))) false
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 (Int (100L)) (Int (298L)) (Int (298L)) false
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 (Int (1L)) (Int (300L)) (Int (2L)) false
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 (Int (3L)) (Int (2L)) (Int (3L)) false
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 (Int ((-1L))) (Int ((-1L))) (Int (9L)) false
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 (Int ((-1L))) (Int (1L)) (Int (0L)) true
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 (Int (200L)) (Int (300L)) (Int (200L)) false
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 (Int (298L)) (Int (100L)) (Int (300L)) false
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 (Int ((-5L))) (Int ((-3L))) (Int ((-5L))) false
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 (Float ((-122.24385010385771))) (Float ((-123.7))) (Float ((-123.04588347134523))) false
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 (Int (9L)) (Int (1L)) (Int (3L)) false
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 (Int ((-2L))) (Int ((-3L))) (Int ((-5L))) true
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 (Int (100L)) (Int (200L)) (Int ((-15L))) false
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 (Int (10L)) (Int ((-2L))) (Int (2L)) false
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 (Int (0L)) (Int (20L)) (Int ((-10L))) false
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 (Int (2L)) (Int (0L)) (Int (2L)) true
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 (Int (3L)) (Int (3L)) (Int (2L)) false
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 (Int (1L)) (Int (10L)) (Int ((-4L))) false
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 (Int (100L)) (Int (50000L)) (Int (50000L)) false
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 (Int (2L)) (Int (2L)) (Int (1L)) false
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 (Int (1000000000L)) (Int ((-5L))) (Int ((-5L))) false
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 (Int ((-1L))) (Int (11L)) (Int (0L)) false
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 (Int (9L)) (Int (10L)) (Int (9L)) false
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 (Float ((-123.7))) (Float ((-123.7))) (Float ((-123.7))) false
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 (Int (20L)) (Int (200L)) (Int (300L)) false
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 (Int (10L)) (Int (20L)) (Int (20L)) false
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 (Int (1L)) (Int (10L)) (Int (3L)) false
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 (Int (10L)) (Int (9L)) (Int (298L)) false
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 (Int (3L)) (Int (3L)) (Int (3L)) false
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 (Int ((-10L))) (Int (1L)) (Int (2L)) false
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 (Int ((-1L))) (Int ((-1L))) (Int ((-1L))) false
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 (Int (1L)) (Int (4L)) (Int (3L)) true
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 (Int (1L)) (Int (100000L)) (Int (3L)) false
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 (Int ((-1L))) (Int (9L)) (Int (298L)) false
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 (Int ((-15L))) (Int ((-2L))) (Int ((-2L))) false
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 (Float ((-123.04588347134523))) (Float ((-123.04588347134523))) (Float ((-123.04588347134523))) false
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 (Int ((-10L))) (Int (1L)) (Int (1L)) false
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 (Int ((-5L))) (Int ((-1L))) (Int ((-6L))) true
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 (Int (1L)) (Int ((-4L))) (Int (100000L)) false
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 (Int (4L)) (Int ((-5L))) (Int (3L)) false
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 (Int (10L)) (Int (1L)) (Int (0L)) false
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 (Int ((-2L))) (Int ((-5L))) (Int ((-5L))) false
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 (Int (100L)) (Int ((-16L))) (Int (200L)) false
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 (Int (99L)) (Int (50000L)) (Int ((-3L))) false
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 (Int (1L)) (Int (100L)) (Int (2L)) false
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 (Int ((-10L))) (Int (0L)) (Int (2L)) false
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 (Int (99L)) (Int (200L)) (Int (99L)) false
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 (Int (0L)) (Int (1L)) (Int (10L)) false
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 (Int (20L)) (Int ((-10L))) (Int ((-10L))) false
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 (Int ((-1L))) (Int ((-6L))) (Int ((-1L))) false
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 (Int ((-15L))) (Int (20L)) (Int (10L)) false
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 (Int ((-10L))) (Int ((-25L))) (Int ((-25L))) false
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 (Int (1L)) (Int (200L)) (Int ((-999999999L))) false
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 (Int (1L)) (Int (2L)) (Int (1L)) true
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 (Int (99999L)) (Int ((-50000L))) (Int (50000L)) false
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 (Int ((-5L))) (Int ((-2L))) (Int ((-5L))) false
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 (Int (99L)) (Int ((-3L))) (Int ((-3L))) false
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 (Int (2L)) (Int (1L)) (Int (2L)) false
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 (Int ((-16L))) (Int ((-17L))) (Int ((-15L))) false
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 (Float ((-123.7))) (Float ((-123.04588347134523))) (Float ((-123.7))) false
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 (Int ((-26L))) (Int ((-25L))) (Int ((-26L))) false
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 (Int (10L)) (Int ((-2L))) (Int (20L)) false
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 (Int (0L)) (Int ((-2L))) (Int (0L)) false
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 (Float ((-122.485440891432))) (Float ((-122.24385010385771))) (Float ((-122.485440891432))) false
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 (Int (1000000000L)) (Int (11L)) (Int (50000L)) false
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 (Int (1L)) (Int ((-20L))) (Int (2L)) false
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 (Int (9L)) (Int ((-1L))) (Int (10L)) true
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 (Int (100L)) (Int (99L)) (Int (99L)) false
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 (Int ((-1L))) (Int ((-3L))) (Int ((-3L))) false
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 (Int ((-3L))) (Int ((-3L))) (Int (298L)) false
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 (Int ((-20L))) (Float ((-123.04588347134523))) (Float ((-122.24385010385771))) false
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 (Int (2L)) (Int (0L)) (Int (50000L)) false
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 (Int (10L)) (Int (1L)) (Int ((-2L))) false
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 (Int (1L)) (Int ((-19L))) (Int ((-19L))) false
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 (Int (10L)) (Int (3L)) (Int (3L)) false
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 (Int ((-10L))) (Int ((-25L))) (Int (10L)) false
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 (Int (50000L)) (Int ((-17L))) (Int (0L)) false
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 (Int ((-20L))) (Float ((-123.04588347134523))) (Int ((-20L))) false
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 (Int ((-26L))) (Int (9L)) (Int (0L)) false
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 (Int (99L)) (Int (11L)) (Int ((-3L))) false
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 (Int (9L)) (Int (100000L)) (Int (1000000000L)) false
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 (Int (3L)) (Int (4L)) (Int (4L)) false
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 (Int ((-3L))) (Int (3L)) (Int ((-3L))) false
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 (Int ((-3L))) (Int (4L)) (Int ((-3L))) false
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 (Int (1L)) (Int (300L)) (Int (3L)) false
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 (Int (98L)) (Int (98L)) (Int (99L)) false
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 (Int (20L)) (Int ((-11L))) (Int ((-9L))) false
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 (Int ((-1L))) (Int (11L)) (Int (99L)) false
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 (Int (100L)) (Int (1000000000L)) (Int ((-5L))) false
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 (Int (3L)) (Int (200L)) (Int (300L)) false
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 (Int (9L)) (Int (2L)) (Int (3L)) false
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 (Int (1000000000L)) (Int ((-50000L))) (Int ((-5L))) false
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 (Int ((-17L))) (Int ((-17L))) (Int ((-17L))) false
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 (Int (50000L)) (Int (101L)) (Int (101L)) false
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 (Int (300L)) (Int (4L)) (Int (4L)) false
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 (Float ((-122.41081028675096))) (Float ((-123.04588347134523))) (Float ((-63.928039388560606))) false
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 (Int ((-11L))) (Int ((-9L))) (Int ((-11L))) false
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 (Int (21L)) (Int (200L)) (Int (300L)) false
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 (Int ((-2L))) (Int (9L)) (Int ((-25L))) false
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 (Int ((-9L))) (Int (10L)) (Int (20L)) false
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 (Int ((-17L))) (Float ((-123.04588347134523))) (Float ((-122.24385010385771))) false
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 (Int (1000000000L)) (Int (20L)) (Int (99L)) false
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 (Int ((-3L))) (Int ((-3L))) (Int ((-3L))) false
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 (Int ((-8L))) (Int (98L)) (Int (100000L)) false
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 (Int (9L)) (Int (1L)) (Int (9L)) false
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 (Int (99L)) (Int (200L)) (Int (98L)) false
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 (Int ((-16L))) (Int ((-25L))) (Int ((-16L))) false
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 (Int (0L)) (Int ((-11L))) (Int (0L)) false
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 (Int (1000000000L)) (Int ((-50000L))) (Int ((-4L))) false
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 (Int (21L)) (Int (99L)) (Int (99L)) false
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 (Int ((-2L))) (Int (1000000000L)) (Int ((-5L))) false
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 (Int ((-1L))) (Int (9L)) (Int (300L)) false
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 (Int (9L)) (Int (10L)) (Int ((-1L))) true
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 (Int ((-1L))) (Int ((-15L))) (Int (298L)) false
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 (Int (200L)) (Int (300L)) (Int (300L)) false
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 (Int ((-3L))) (Int ((-5L))) (Int ((-6L))) false
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 (Int ((-4L))) (Int (0L)) (Int ((-1L))) false
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 (Int ((-26L))) (Int ((-50000L))) (Int ((-5L))) false
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 (Int (9L)) (Int (10L)) (Int ((-5L))) false
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 (Int (50000L)) (Int (9L)) (Int (50000L)) false
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 (Int ((-6L))) (Int ((-6L))) (Int ((-6L))) false
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 (Int (99L)) (Int (199L)) (Int (98L)) false
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 (Int ((-2L))) (Int (8L)) (Int (9L)) false
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 (Int (1L)) (Int (20L)) (Int (11L)) false
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 (Float (143.7)) (Float (143.7)) (Float (143.7)) false
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 (Int ((-1L))) (Int (3L)) (Int (298L)) false
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 (Int ((-16L))) (Int ((-2L))) (Int ((-5L))) false
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 (Int ((-1L))) (Int (0L)) (Int (9L)) false
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 (Int (3L)) (Int (2L)) (Int (4L)) false
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 (Int (21L)) (Int (9L)) (Int (9L)) false
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 (Int ((-18L))) (Int ((-17L))) (Int (11L)) false
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 (Int (20L)) (Int ((-18L))) (Int ((-18L))) false
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 (Int (10L)) (Int ((-17L))) (Int (298L)) false
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 (Int (10L)) (Int ((-4L))) (Int ((-2L))) false
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 (Int (3L)) (Int (1L)) (Int (3L)) false
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 (Int (3L)) (Int (4L)) (Int (3L)) false
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 (Int (199L)) (Int ((-50000L))) (Int (50000L)) false
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 (Int (1L)) (Int (3L)) (Int (1L)) false
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 (Int (9L)) (Int (100000L)) (Int (0L)) false
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 (Int ((-16L))) (Int ((-17L))) (Int ((-17L))) false
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 (Int (100L)) (Int (200L)) (Int (21L)) false
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 (Int (19L)) (Int (20L)) (Int (20L)) false
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 (Int (2L)) (Int (1L)) (Int ((-19L))) false
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 (Int (100L)) (Int ((-15L))) (Int ((-25L))) false
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 (Int ((-26L))) (Int (9L)) (Int ((-26L))) false
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 (Float ((-123.04588347134523))) (Float ((-63.928039388560606))) (Float ((-122.485440891432))) false
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 (Int (100000L)) (Int ((-50000L))) (Int (99L)) false
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 (Float ((-123.7))) (Float ((-123.04588347134523))) (Float ((-122.485440891432))) false
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 (Int ((-5L))) (Float ((-123.04588347134523))) (Float ((-122.24385010385771))) false
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 (Int (10L)) (Int ((-10L))) (Int (1000000000L)) false
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 (Int (1000000000L)) (Int ((-4L))) (Int ((-50000L))) false
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 (Int ((-4L))) (Int (101L)) (Int (101L)) false
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 (Int ((-18L))) (Int (11L)) (Int ((-18L))) false
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 (Int (200L)) (Int (9L)) (Int ((-1L))) false
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 (Int ((-10L))) (Int (2L)) (Int (1L)) false
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 (Float ((-123.7))) (Float ((-123.79139763762555))) (Float ((-123.7))) false
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 (Int ((-15L))) (Int ((-3L))) (Int (1L)) false
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 (Int ((-2L))) (Int (1000000000L)) (Int ((-50000L))) false
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 (Int ((-4L))) (Int ((-5L))) (Int ((-1L))) true
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 (Int (9L)) (Int (98L)) (Int (10L)) false
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 (Int ((-16L))) (Int ((-25L))) (Int ((-25L))) false
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 (Int ((-15L))) (Int (1L)) (Int (2L)) false
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 (Int (20L)) (Int (2L)) (Int (1L)) false
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 (Int (11L)) (Int (298L)) (Int (298L)) false
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 (Int (1L)) (Int ((-4L))) (Int (3L)) false
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 (Int (100L)) (Int ((-26L))) (Int (300L)) false
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 (Int ((-1L))) (Int (100L)) (Int (1L)) false
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 (Float ((-122.24385010385771))) (Float ((-123.7))) (Float ((-85.81130743495204))) false
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 (Int (1L)) (Int ((-9L))) (Int ((-9L))) false
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 (Int ((-3L))) (Int ((-50000L))) (Int ((-3L))) false
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 (Int ((-1L))) (Int (0L)) (Int (0L)) false
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 (Int ((-50000L))) (Int ((-50000L))) (Int ((-50000L))) false
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 (Int (12L)) (Int ((-8L))) (Int ((-18L))) false
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 (Int ((-4L))) (Int (99999L)) (Int ((-3L))) false
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 (Int ((-26L))) (Int ((-25L))) (Int ((-25L))) false
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 (Int (98L)) (Int (4L)) (Int ((-3L))) false
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 (Int (101L)) (Int (200L)) (Int (21L)) false
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 (Int ((-5L))) (Float ((-123.80980628085806))) (Float ((-122.24385010385771))) false
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 (Int (100L)) (Int ((-16L))) (Int (100L)) false
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 (Int ((-10L))) (Int ((-1L))) (Int (2L)) false
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 (Int ((-4L))) (Int (0L)) (Int (0L)) false
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 (Int (101L)) (Int (9L)) (Int ((-2L))) false
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 (Int ((-25L))) (Int (100L)) (Int (2L)) false
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 (Int (1000000000L)) (Int (11L)) (Int (11L)) false
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 (Int ((-8L))) (Int ((-25L))) (Int ((-25L))) false
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 (Int ((-26L))) (Int ((-25L))) (Int (8L)) false
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 (Int ((-10L))) (Int (50000L)) (Int (10L)) false
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 (Int ((-26L))) (Int ((-25L))) (Int ((-27L))) false
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 (Float (143.7)) (Int ((-20L))) (Float ((-123.80980628085806))) false
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 (Int (21L)) (Int (0L)) (Int (2L)) false
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 (Int ((-1L))) (Int (298L)) (Int ((-1L))) false
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 (Int (101L)) (Int (3L)) (Int (2L)) false
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 (Int (100L)) (Int ((-5L))) (Int (100L)) false
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 (Int ((-5L))) (Int ((-5L))) (Int ((-5L))) false
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 (Int (99L)) (Int ((-25L))) (Int (99L)) false
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 (Int ((-10L))) (Int (3L)) (Int ((-1L))) false
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 (Int (19L)) (Int (297L)) (Int (298L)) false
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 (Int (9L)) (Int (1L)) (Int (2L)) false
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 (Int ((-2L))) (Int ((-3L))) (Int ((-50000L))) false
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 (Int ((-18L))) (Int ((-16L))) (Int (11L)) false
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 (Int (0L)) (Int ((-2L))) (Int ((-1L))) false
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 (Int (2L)) (Int (1L)) (Int (3L)) true
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 (Float (143.7)) (Int ((-20L))) (Float ((-123.79139763762555))) false
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 (Int (0L)) (Int (1L)) (Int (1L)) true
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 (Int (99999L)) (Int (9L)) (Int (99L)) false
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 (Int (3L)) (Int (4L)) (Int (5L)) false
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 (Int (0L)) (Int (1L)) (Int ((-15L))) false
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 (Int ((-50000L))) (Int (50000L)) (Int (199L)) false
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 (Int ((-50000L))) (Int ((-3L))) (Int ((-50000L))) false
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 (Int ((-15L))) (Int ((-25L))) (Int ((-25L))) false
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 (Float ((-85.81130743495204))) (Float ((-123.80980628085806))) (Float ((-123.04588347134523))) false
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 (Int (99999L)) (Int (98L)) (Int ((-17L))) false
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 (Int ((-1L))) (Int (10L)) (Int ((-1L))) false
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 (Int (1000000000L)) (Int ((-999999999L))) (Int ((-3L))) false
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 (Int (8L)) (Int (99L)) (Int (8L)) false
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 (Int (1L)) (Int ((-10L))) (Int ((-20L))) false
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 (Int (21L)) (Int (2L)) (Int ((-17L))) false
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 (Int (297L)) (Int (99L)) (Int (1L)) false
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 (Int (100L)) (Int (2L)) (Int (2L)) false
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 (Int (50000L)) (Int (10L)) (Int (50000L)) false
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 (Int (0L)) (Int (0L)) (Int ((-27L))) false
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 (Int (1L)) (Int (3L)) (Int (0L)) false
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 (Int ((-26L))) (Int ((-10L))) (Int ((-26L))) false
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 (Int ((-17L))) (Int ((-18L))) (Int ((-17L))) false
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 (Int ((-9L))) (Int (3L)) (Int (99999L)) false
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 (Int (8L)) (Int (8L)) (Int (2L)) false
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 (Int (2L)) (Int (0L)) (Int ((-3L))) false
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 (Int (10L)) (Int (20L)) (Int (10L)) true
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 (Int ((-26L))) (Int ((-26L))) (Int ((-26L))) false
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 (Int ((-11L))) (Int ((-16L))) (Int ((-14L))) false
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 (Int (49999L)) (Int ((-3L))) (Int ((-3L))) false
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 (Int (101L)) (Int (10L)) (Int ((-2L))) false
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 (Int (1L)) (Int (19L)) (Int (2L)) false
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 (Int (9L)) (Int ((-2L))) (Int (20L)) false
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 (Int ((-20L))) (Float ((-123.7))) (Int ((-20L))) false
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 (Int ((-20L))) (Int ((-20L))) (Int ((-20L))) false
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 (Int (1L)) (Int ((-16L))) (Int (1L)) false
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 (Float ((-26.09071999120809))) (Float (65.58608597419911)) (Float ((-43.14648859197439))) false
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 (Int (2L)) (Int ((-17L))) (Int (2L)) false
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 (Int (98L)) (Int (98L)) (Int (98L)) false
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 (Int ((-18L))) (Int ((-50000L))) (Int ((-5L))) false
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 (Int (5L)) (Int ((-17L))) (Int ((-3L))) false
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 (Int (199L)) (Int (2L)) (Int (10L)) false
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 (Int ((-2L))) (Int (1000000000L)) (Int ((-1L))) false
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 (Int (100L)) (Int ((-21L))) (Int ((-20L))) false
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 (Int ((-9L))) (Int (3L)) (Int (1L)) false
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 (Int (20L)) (Int ((-11L))) (Int ((-11L))) false
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 (Float ((-85.81130743495204))) (Float ((-123.80980628085806))) (Float ((-63.928039388560606))) false
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 (Int ((-1L))) (Int (10L)) (Int ((-21L))) false
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 (Int ((-5L))) (Int ((-19L))) (Int ((-5L))) false
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 (Int (4L)) (Int ((-6L))) (Int (4L)) false
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 (Float ((-85.81130743495204))) (Float ((-123.04588347134523))) (Float ((-123.04588347134523))) false
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 (Int (50000L)) (Int ((-17L))) (Int ((-17L))) false
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 (Int ((-1L))) (Int (0L)) (Int (98L)) false
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 (Int ((-1L))) (Int ((-20L))) (Int ((-1L))) false
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 (Int ((-11L))) (Int ((-9L))) (Int ((-12L))) false
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 (Int (299L)) (Int (9L)) (Int (298L)) false
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 (Int ((-19L))) (Int ((-14L))) (Int ((-16L))) false
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 (Int ((-11L))) (Int (11L)) (Int (99L)) false
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 (Int ((-4L))) (Int ((-9L))) (Int ((-4L))) false
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 (Int ((-15L))) (Int (20L)) (Int (11L)) false
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 (Int (9L)) (Int ((-2L))) (Int (99999L)) false
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 (Int ((-19L))) (Float ((-123.04588347134523))) (Int ((-20L))) false
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 (Int (300L)) (Int (11L)) (Int (4L)) false
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 (Int (5L)) (Int ((-26L))) (Int ((-1L))) false
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 (Float ((-26.09071999120809))) (Float ((-123.7))) (Float ((-123.04588347134523))) false
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 (Int ((-17L))) (Int (1L)) (Int (1L)) false
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 (Int (10L)) (Int (11L)) (Int (10L)) false
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 (Int (99L)) (Int ((-4L))) (Int (298L)) false
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 (Int ((-4L))) (Int ((-5L))) (Int (1000000000L)) false
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 (Int ((-50000L))) (Int (100000L)) (Int ((-50000L))) false
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 (Int ((-1L))) (Int ((-20L))) (Int ((-2L))) false
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 (Int ((-2L))) (Int ((-1L))) (Int ((-2L))) false
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 (Float (143.7)) (Float (65.58608597419911)) (Int ((-20L))) false
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 (Int ((-26L))) (Int ((-10L))) (Int ((-10L))) false
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 (Int ((-16L))) (Int (1L)) (Int ((-16L))) false
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 (Int ((-3L))) (Int ((-21L))) (Int (100L)) false
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 (Int ((-2L))) (Int (8L)) (Int ((-2L))) false
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 (Int (1L)) (Int (19L)) (Int (0L)) false
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 (Int (19L)) (Int (298L)) (Int ((-8L))) false
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 (Int (9L)) (Int ((-8L))) (Int (10L)) false
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 (Int ((-16L))) (Int (1L)) (Int ((-18L))) false
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 (Int (1L)) (Int ((-17L))) (Int (1L)) false
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 (Int ((-10L))) (Int (2L)) (Int (100000L)) false
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 (Int (8L)) (Int (8L)) (Int (8L)) false
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 (Int (199L)) (Int (200L)) (Int (301L)) false
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 (Int ((-2L))) (Int (9L)) (Int (20L)) false
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 (Int (1L)) (Int (2L)) (Int (0L)) false
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 (Int ((-17L))) (Int ((-25L))) (Int ((-25L))) false
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 (Int (9L)) (Int (2L)) (Int (2L)) false
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 (Int (99L)) (Int ((-3L))) (Int (9L)) false
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 (Int (19L)) (Int (2L)) (Int (9L)) false
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 (Int ((-10L))) (Int ((-9L))) (Int ((-10L))) false
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 (Int (19L)) (Int (1000000000L)) (Int ((-17L))) false
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 (Int ((-2L))) (Int ((-1L))) (Int (297L)) false
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 (Int (1000000000L)) (Int ((-6L))) (Int ((-18L))) false
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 (Int (19L)) (Int (101L)) (Int (2L)) false
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 (Int ((-18L))) (Int ((-14L))) (Int ((-16L))) false
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 (Int (99999L)) (Int (200L)) (Int (21L)) false
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 (Int ((-2L))) (Int ((-4L))) (Int (2L)) true
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 (Int (19L)) (Int (18L)) (Int (0L)) false
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 (Int ((-8L))) (Int ((-5L))) (Int ((-1L))) false
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 (Int (2L)) (Int (20L)) (Int (19L)) false
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 (Int ((-8L))) (Int ((-6L))) (Int (0L)) false
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 (Int (200L)) (Int ((-27L))) (Int (200L)) false
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 (Int ((-50000L))) (Int ((-19L))) (Int ((-19L))) false
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 (Float ((-121.05003417314278))) (Float ((-123.7))) (Float ((-122.24385010385771))) false
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 (Int (20L)) (Int ((-11L))) (Int ((-2L))) false
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 (Int ((-3L))) (Int (0L)) (Int (0L)) false
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 (Int ((-9L))) (Int (50000L)) (Int (1L)) false
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 (Int ((-4L))) (Int (11L)) (Int (11L)) false
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 (Int (6L)) (Int (3L)) (Int (5L)) false
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 (Int (9L)) (Int (0L)) (Int (0L)) false
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 (Int (18L)) (Int (10L)) (Int (1L)) false
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 (Int ((-50000L))) (Int ((-7L))) (Int ((-8L))) false
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 (Int (1L)) (Int ((-15L))) (Int ((-5L))) false
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 (Int (8L)) (Int (20L)) (Int (10L)) false
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 (Int ((-3L))) (Int (1L)) (Int (0L)) false
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 (Int ((-18L))) (Int ((-17L))) (Int (12L)) false
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 (Int (1L)) (Int (0L)) (Int ((-3L))) false
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 (Int (98L)) (Int (2L)) (Int (2L)) false
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 (Int (1L)) (Int (1L)) (Int ((-11L))) false
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 (Int ((-21L))) (Int (10L)) (Int ((-24L))) false
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 (Float ((-63.92630339077474))) (Float ((-123.7))) (Float ((-123.7))) false
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 (Int ((-11L))) (Int ((-1L))) (Int ((-1L))) false
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 (Int ((-17L))) (Int ((-17L))) (Int (50000L)) false
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 (Int (100L)) (Int (1L)) (Int (2L)) false
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 (Int (1L)) (Int ((-15L))) (Int (2L)) false
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 (Int ((-23L))) (Int (3L)) (Int ((-24L))) false
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 (Int (0L)) (Int (50000L)) (Int (0L)) false
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 (Int (300L)) (Int (2L)) (Int (300L)) false
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 (Int (100L)) (Int ((-26L))) (Int (301L)) false
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 (Int (98L)) (Int (97L)) (Int (99L)) false
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 (Int (1L)) (Int ((-15L))) (Int ((-4L))) false
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 (Int ((-4L))) (Int ((-4L))) (Int ((-4L))) false
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 (Int ((-23L))) (Int (3L)) (Int (4L)) false
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 (Int ((-26L))) (Int ((-6L))) (Int ((-6L))) false
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 (Int (0L)) (Int ((-12L))) (Int (0L)) false
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 (Int (97L)) (Int (1L)) (Int (1L)) false
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 (Int ((-3L))) (Int (99L)) (Int ((-5L))) false
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 (Int (10L)) (Int ((-10L))) (Int ((-10L))) false
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 (Int (10L)) (Int (10L)) (Int ((-5L))) false
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 (Float ((-122.52113657785281))) (Float ((-123.7))) (Float ((-123.7))) false
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 (Int (100000L)) (Int (9L)) (Int ((-50000L))) false
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 (Int ((-2L))) (Int ((-3L))) (Int ((-2L))) false
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 (Int ((-26L))) (Int ((-3L))) (Int ((-26L))) false
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 (Int ((-999999999L))) (Int ((-1L))) (Int (0L)) false
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 (Int ((-26L))) (Int ((-18L))) (Int ((-26L))) false
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 (Int (21L)) (Int (50000L)) (Int ((-9L))) false
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 (Int (2L)) (Int (9L)) (Int (9L)) false
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 (Int (9L)) (Int ((-1L))) (Int ((-1L))) false
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 (Int ((-12L))) (Int ((-3L))) (Int (2L)) false
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 (Int ((-7L))) (Int ((-25L))) (Int ((-25L))) false
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 (Int (9L)) (Int (3L)) (Int (9L)) false
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 (Int (299L)) (Int (9L)) (Int (2L)) false
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 (Int ((-26L))) (Int ((-7L))) (Int ((-6L))) false
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 (Int ((-21L))) (Int (0L)) (Int (1L)) false
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 (Int (297L)) (Int (9L)) (Int (297L)) false
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 (Int (1L)) (Int ((-19L))) (Int (1L)) false
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 (Int (0L)) (Int ((-7L))) (Int (1L)) false
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 (Int ((-1L))) (Int (10L)) (Int (298L)) false
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 (Int ((-3L))) (Int ((-1L))) (Int ((-6L))) false
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 (Int (10L)) (Int (0L)) (Int (10L)) true
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 (Int (50000L)) (Int (9L)) (Int (50001L)) false
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 (Int (19L)) (Int ((-17L))) (Int (1000000000L)) false
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 (Int (20L)) (Int ((-11L))) (Int (20L)) false
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 (Int (9L)) (Int ((-21L))) (Int (20L)) false
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 (Int ((-11L))) (Int (9L)) (Int (3L)) false
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 (Int (99L)) (Int (50000L)) (Int (50001L)) false
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 (Int ((-2L))) (Int (1L)) (Int ((-16L))) false
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 (Int (9L)) (Int ((-11L))) (Int ((-21L))) false
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 (Int (4L)) (Int (100L)) (Int ((-26L))) false
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 (Int ((-3L))) (Int (0L)) (Int ((-9L))) false
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 (Int ((-26L))) (Int ((-2L))) (Int (0L)) false
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 (Int ((-23L))) (Int (199L)) (Int (301L)) false
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 (Float ((-123.80980628085806))) (Float ((-63.928039388560606))) (Float ((-63.928039388560606))) false
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 (Int ((-7L))) (Int ((-11L))) (Int ((-11L))) false
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 (Int (98L)) (Int (199L)) (Int (98L)) false
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 (Float ((-133.05801264464378))) (Float ((-158.77390086318815))) (Float ((-123.7))) false
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 (Int (11L)) (Int ((-4L))) (Int ((-2L))) false
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 (Int ((-1L))) (Int (10L)) (Int ((-20L))) false
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 (Int ((-17L))) (Int (8L)) (Int ((-2L))) false
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 (Int (1L)) (Int ((-999999999L))) (Int ((-19L))) false
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 (Int ((-11L))) (Int ((-10L))) (Int ((-11L))) false
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 (Int (9L)) (Int (8L)) (Int (300L)) false
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 (Int (9L)) (Int (2L)) (Int (99L)) false
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 (Int ((-26L))) (Int ((-19L))) (Int ((-20L))) false
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 (Float ((-123.15481051647677))) (Float ((-125.39787417952873))) (Float ((-122.485440891432))) false
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 (Int ((-3L))) (Int (50000L)) (Int (50000L)) false
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 (Int (100L)) (Int ((-5L))) (Int (99L)) false
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 (Int (1000000000L)) (Int ((-10L))) (Int ((-9L))) false
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 (Int (9L)) (Int (299L)) (Int (298L)) false
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 (Int (13L)) (Int ((-4L))) (Int ((-8L))) false
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 (Int (1L)) (Int (301L)) (Int (300L)) true
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 (Int (9L)) (Int (0L)) (Int (10L)) false
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 (Int (100L)) (Int ((-8L))) (Int (100L)) false
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 (Int (4L)) (Int ((-4L))) (Int ((-2L))) false
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 (Int (100L)) (Int ((-25L))) (Int (100L)) false
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 (Int ((-19L))) (Int ((-19L))) (Int ((-19L))) false
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 (Int (2L)) (Int (4L)) (Int (3L)) false
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 (Int ((-17L))) (Int ((-25L))) (Int ((-20L))) false
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 (Int (99L)) (Int ((-10L))) (Int (1000000000L)) false
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 (Int ((-1L))) (Int (97L)) (Int ((-1L))) false
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 (Int ((-9L))) (Int (50001L)) (Int (20L)) false
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 (Int ((-5L))) (Float ((-123.04588347134523))) (Float (143.7)) false
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 (Int ((-12L))) (Int (20L)) (Int (20L)) false
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 (Int ((-3L))) (Int (9L)) (Int (9L)) false
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 (Int ((-25L))) (Int (100000L)) (Int ((-25L))) false
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 (Int ((-4L))) (Int ((-1L))) (Int ((-1L))) false
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 (Int (199L)) (Int (3L)) (Int (9L)) false
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 (Int (2L)) (Int (199L)) (Int (2L)) false
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 (Int (97L)) (Int ((-2L))) (Int ((-1L))) false
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 (Int (3L)) (Int (4L)) (Int (18L)) false
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 (Int ((-25L))) (Int (300L)) (Int ((-25L))) false
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 (Int (1000000000L)) (Int ((-50000L))) (Int (1000000000L)) false
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 (Int (9L)) (Int (9L)) (Int (20L)) false
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 (Int (99999L)) (Int (0L)) (Int (12L)) false
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 (Int ((-19L))) (Float ((-123.04588347134523))) (Int ((-19L))) false
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 (Int ((-1L))) (Int ((-999999999L))) (Int ((-3L))) false
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 (Int (1L)) (Int (3L)) (Int ((-12L))) false
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 (Int (4L)) (Int (2L)) (Int (3L)) false
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 (Int (4L)) (Int (4L)) (Int (2L)) false
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 (Int ((-2L))) (Int ((-999999999L))) (Int ((-2L))) false
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 (Int ((-16L))) (Int ((-18L))) (Int (8L)) false
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 (Int (297L)) (Int (3L)) (Int (3L)) false
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 (Int (20L)) (Int ((-12L))) (Int ((-2L))) false
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 (Int (3L)) (Int (2L)) (Int (2L)) false
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 (Int (200L)) (Int (8L)) (Int (10L)) false
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 (Int ((-24L))) (Int (97L)) (Int (99L)) false
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 (Int ((-5L))) (Int ((-1L))) (Int ((-1L))) false
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 (Int ((-15L))) (Int ((-2L))) (Int (1L)) false
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 (Int ((-5L))) (Int (1000000000L)) (Int (1000000000L)) false
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 (Int (10L)) (Int ((-2L))) (Int (298L)) false
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 (Int (3L)) (Int (0L)) (Int ((-17L))) false
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 (Int (201L)) (Int (8L)) (Int (10L)) false
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 (Int (19L)) (Int (1000000000L)) (Int (19L)) false
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 (Int ((-1L))) (Int ((-1L))) (Int (6L)) false
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 (Int (9L)) (Int (100000L)) (Int (1L)) false
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 (Int (13L)) (Int ((-2L))) (Int ((-4L))) false
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 (Int (11L)) (Int ((-1L))) (Int ((-1L))) false
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 (Int (50000L)) (Int (100000L)) (Int (50000L)) true
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 (Int (100L)) (Int (9L)) (Int (296L)) false
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 (Int (1000000000L)) (Int (301L)) (Int (99L)) false
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 (Int (4L)) (Int (4L)) (Int (5L)) false
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 (Int ((-10L))) (Int (98L)) (Int (10L)) false
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 (Int (0L)) (Int (2L)) (Int (0L)) false
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 (Int ((-23L))) (Int (301L)) (Int (301L)) false
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 (Int (0L)) (Int (297L)) (Int ((-1L))) false
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 (Int (4L)) (Int (3L)) (Int (4L)) false
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 (Int ((-20L))) (Float ((-85.81130743495204))) (Int ((-20L))) false
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 (Int ((-10L))) (Int ((-2L))) (Int ((-9L))) false
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 (Int ((-5L))) (Int ((-2L))) (Int ((-3L))) true
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 (Int ((-7L))) (Int (101L)) (Int ((-5L))) false
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 (Int (100000L)) (Int ((-50000L))) (Int (49999L)) false
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 (Int (49999L)) (Int (49998L)) (Int (100000L)) false
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 (Int (1L)) (Int (302L)) (Int (300L)) false
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 (Int (1000000000L)) (Int (99L)) (Int (1000000000L)) false
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 (Int ((-18L))) (Int (299L)) (Int (50000L)) false
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 (Int ((-1L))) (Int ((-1L))) (Int (0L)) true
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 (Int ((-25L))) (Int (98L)) (Int (98L)) false
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 (Int ((-49999L))) (Int (100000L)) (Int ((-49999L))) false
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 (Float ((-85.81130743495204))) (Float ((-73.00304039697114))) (Float ((-123.7))) false
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 (Int (300L)) (Int (1000000000L)) (Int ((-17L))) false
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 (Float ((-123.7))) (Float ((-123.7))) (Float (65.58608597419911)) false
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 (Int ((-25L))) (Int ((-26L))) (Int ((-26L))) false
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 (Int ((-25L))) (Int ((-27L))) (Int ((-25L))) false
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 (Int (4L)) (Int ((-1L))) (Int ((-10L))) false
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 (Int ((-1L))) (Int ((-6L))) (Int ((-2L))) false
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 (Int (99L)) (Int ((-24L))) (Int (99L)) false
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 (Int (20L)) (Int ((-15L))) (Int ((-24L))) false
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 (Int ((-26L))) (Int (199L)) (Int ((-27L))) false
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 (Int ((-2L))) (Int ((-5L))) (Int (50001L)) false
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 (Int (3L)) (Int ((-3L))) (Int (3L)) false
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 (Float ((-123.04588347134523))) (Float ((-122.24385010385771))) (Float ((-123.04588347134523))) false
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 (Int ((-21L))) (Int (9L)) (Int ((-1L))) false
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 (Int (0L)) (Int (1L)) (Int (0L)) false
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 (Int (1000000000L)) (Int ((-18L))) (Int ((-18L))) false
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 (Int (301L)) (Int (300L)) (Int (301L)) false
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 (Int ((-27L))) (Int ((-25L))) (Int ((-25L))) false
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 (Int ((-2L))) (Int ((-5L))) (Int (50002L)) false
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 (Int (99L)) (Int (9L)) (Int (9L)) false
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 (Int ((-17L))) (Int ((-16L))) (Int (9L)) false
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 (Int (50001L)) (Int (50000L)) (Int (50000L)) false
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 (Int (0L)) (Int (5L)) (Int (5L)) true
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 (Int (5L)) (Int (0L)) (Int (5L)) true
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 (Int (5L)) (Int (5L)) (Int (0L)) true
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 (Int (1L)) (Int (2L)) (Int ((-3L))) false
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 (Float (1.5)) (Float (2.5)) (Int (3L)) false
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 (Float (1.234567891)) (Float (2.345678912)) (Float (3.456789123)) false
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 (Int (9999999999L)) (Int (9999999999L)) (Int (19999999998L)) true
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 (Int (2147483647L)) (Int ((-2147483648L))) (Int (0L)) false
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 (Int (System.Int64.MinValue)) (Int (0L)) (Int (9223372036854775807L)) false
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 (Int (2L)) (Int ((-5L))) (Int (2L)) false
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 (Int ((-25L))) (Int (100L)) (Int (50000L)) false
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 (Int (2L)) (Int (50000L)) (Int ((-4L))) false
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 (Int ((-10L))) (Int (1000000000L)) (Int ((-25L))) false
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 (Int ((-10L))) (Int (1000000001L)) (Int (1000000000L)) false
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 (Int (1000000001L)) (Int (1000000001L)) (Int (1000000001L)) false
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 (Int ((-3L))) (Int ((-5L))) (Int ((-3L))) false
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 (Int (0L)) (Int (1L)) (Int (300L)) false
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 (Int ((-25L))) (Int (1L)) (Int (50000L)) false
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 (Int (11L)) (Int (10L)) (Int (20L)) false
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 (Int (11L)) (Int ((-5L))) (Int (2L)) false
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 (Int (1000000001L)) (Int ((-5L))) (Int (2L)) false
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 (Int ((-50000L))) (Int (99L)) (Int (2L)) false
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 (Int (1000000000L)) (Int ((-50000L))) (Int ((-25L))) false
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 (Int (1000000001L)) (Int (1000000000L)) (Int ((-25L))) false
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 (Int ((-2L))) (Int ((-5L))) (Int ((-3L))) true
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 (Int (100000L)) (Int (1000000001L)) (Int (1000000001L)) false
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 (Int (2L)) (Int (0L)) (Int (1000000001L)) false
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 (Int (20L)) (Int (20L)) (Int (20L)) false
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 (Int (1000000000L)) (Int (1000000000L)) (Int ((-25L))) false
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 (Int ((-5L))) (Int ((-4L))) (Int ((-5L))) false
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 (Int ((-5L))) (Int ((-4L))) (Int ((-2L))) false
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 (Int (1000000000L)) (Int (1000000000L)) (Int (1000000000L)) false
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 (Int ((-4L))) (Int ((-4L))) (Int ((-5L))) false
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 (Int (11L)) (Int ((-4L))) (Int (2L)) false
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 (Int (20L)) (Int (10L)) (Int (20L)) false
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 (Int ((-999999999L))) (Int (1L)) (Int (1L)) false
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 (Int (1000000001L)) (Int (1000000001L)) (Int (1000000000L)) false
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 (Int (1000000000L)) (Int (3L)) (Int (3L)) false
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 (Int ((-4L))) (Int (0L)) (Int (1000000001L)) false
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 (Int ((-10L))) (Int ((-25L))) (Int (200L)) false
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 (Int (1000000000L)) (Int (2L)) (Int (3L)) false
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 (Int (1000000001L)) (Int ((-5L))) (Int (1000000001L)) false
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 (Int ((-5L))) (Int ((-4L))) (Int ((-3L))) false
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 (Int ((-4L))) (Int ((-5L))) (Int ((-3L))) false
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 (Int (1000000000L)) (Int (1000000000L)) (Int ((-4L))) false
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 (Int ((-10L))) (Int ((-15L))) (Int (11L)) false
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 (Int ((-4L))) (Int (2L)) (Int (2L)) false
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 (Int (11L)) (Int (11L)) (Int ((-6L))) false
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 (Int (1000000000L)) (Int (300L)) (Int ((-25L))) false
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 (Int (50000L)) (Int (1000000000L)) (Int (50000L)) false
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 (Int (100L)) (Int (50000L)) (Int (100L)) false
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 (Int (11L)) (Int (20L)) (Int (10L)) false
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 (Int (2L)) (Int (1000000000L)) (Int (1000000001L)) false
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 (Int (0L)) (Int (1000000001L)) (Int (1000000001L)) true
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 (Int (101L)) (Int (200L)) (Int ((-6L))) false
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 (Int ((-25L))) (Int (100L)) (Int ((-2L))) false
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 (Int (19L)) (Int (10L)) (Int ((-6L))) false
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 (Int ((-25L))) (Int (200L)) (Int (200L)) false
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 (Int (20L)) (Int (100L)) (Int (20L)) false
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 (Int (1000000000L)) (Int ((-2L))) (Int (200L)) false
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 (Int (1L)) (Int (1000000000L)) (Int (1000000000L)) false
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 (Int (2L)) (Int (1L)) (Int (1000000001L)) false
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 (Int ((-6L))) (Int (50000L)) (Int (1L)) false
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 (Int (1000000000L)) (Int (0L)) (Int (1000000000L)) true
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 (Int (1L)) (Int (301L)) (Int (301L)) false
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 (Int (1000000000L)) (Int (1000000000L)) (Int (200L)) false
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 (Int (1L)) (Int (300L)) (Int (301L)) true
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 (Int ((-4L))) (Int ((-2L))) (Int (200L)) false
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 (Int ((-4L))) (Int (200L)) (Int (200L)) false
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 (Int (20L)) (Int (100L)) (Int ((-15L))) false
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 (Int (2L)) (Int (1000000002L)) (Int (2L)) false
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 (Int (300L)) (Int (0L)) (Int (3L)) false
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 (Int (50000L)) (Int (300L)) (Int (50000L)) false
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 (Int ((-25L))) (Int (1L)) (Int (1L)) false
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 (Int (1000000000L)) (Int ((-25L))) (Int ((-25L))) false
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 (Int ((-4L))) (Int ((-5L))) (Int ((-5L))) false
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 (Int ((-5L))) (Int ((-4L))) (Int ((-4L))) false
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 (Int (10L)) (Int ((-6L))) (Int (19L)) false
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 (Float (143.7)) (Int ((-50000L))) (Float (143.7)) false
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 (Int (100000L)) (Int (50001L)) (Int (10L)) false
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 (Int (300L)) (Int (10L)) (Int (10L)) false
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 (Int (1000000000L)) (Int (50000L)) (Int (1L)) false
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 (Int (11L)) (Int (2L)) (Int (11L)) false
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 (Int ((-20L))) (Int ((-2L))) (Int ((-25L))) false
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 (Int (2L)) (Int (100000L)) (Int ((-3L))) false
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 (Int (1000000000L)) (Int ((-25L))) (Int (1000000000L)) false
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 (Float (136.0442877868332)) (Int ((-20L))) (Float ((-123.7))) false
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 (Int (11L)) (Int (10L)) (Int (300L)) false
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 (Int ((-2L))) (Int (1L)) (Int (0L)) false
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 (Int (100000L)) (Int ((-3L))) (Int (100000L)) false
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 (Int (1000000001L)) (Int (101L)) (Int (1000000001L)) false
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 (Int (0L)) (Int (0L)) (Int (1000000000L)) false
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 (Int (11L)) (Int ((-2L))) (Int ((-21L))) false
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 (Int (0L)) (Int (0L)) (Int ((-6L))) false
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 (Int (100L)) (Int ((-24L))) (Int (100L)) false
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 (Int (200L)) (Int (200L)) (Int (200L)) false
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 (Int (0L)) (Int (1000000001L)) (Int (0L)) false
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 (Int (19L)) (Int (10L)) (Int (20L)) false
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 (Int (100000L)) (Int (20L)) (Int (100000L)) false
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 (Int (19L)) (Int (20L)) (Int (100L)) false
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 (Int ((-3L))) (Int ((-1L))) (Int (101L)) false
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 (Int ((-999999999L))) (Int (20L)) (Int (100L)) false
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 (Int (1000000001L)) (Int (1000000000L)) (Int (1000000000L)) false
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 (Int ((-3L))) (Int ((-5L))) (Int ((-4L))) false
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 (Int (2L)) (Int ((-10L))) (Int ((-6L))) false
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 (Int (200L)) (Int (200L)) (Int ((-4L))) false
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 (Int (50000L)) (Int (301L)) (Int (50000L)) false
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 (Int ((-5L))) (Int (20L)) (Int ((-2L))) false
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 (Int (1000000000L)) (Int ((-2L))) (Int (201L)) false
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 (Int (50001L)) (Int (0L)) (Int (1000000001L)) false
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 (Int (1000000000L)) (Int ((-4L))) (Int (3L)) false
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 (Int (300L)) (Int (0L)) (Int (300L)) true
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 (Int (200L)) (Int (200L)) (Int ((-24L))) false
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 (Int (1000000001L)) (Int (200L)) (Int (0L)) false
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 (Int (20L)) (Int (21L)) (Int (20L)) false
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 (Float ((-123.7))) (Int ((-20L))) (Float ((-123.7))) false
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 (Int (10L)) (Int ((-6L))) (Int (50001L)) false
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 (Int (11L)) (Int (2L)) (Int ((-4L))) false
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 (Int (11L)) (Int ((-4L))) (Int (10L)) false
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 (Int ((-1L))) (Int (21L)) (Int (20L)) true
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 (Int (22L)) (Int (20L)) (Int (100L)) false
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 (Int (10L)) (Int (19L)) (Int (19L)) false
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 (Int ((-50000L))) (Int (2L)) (Int (2L)) false
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 (Int ((-25L))) (Int ((-25L))) (Int ((-25L))) false
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 (Int ((-49999L))) (Int ((-50000L))) (Int (2L)) false
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 (Int ((-3L))) (Int (1L)) (Int (1L)) false
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 (Int (3L)) (Int (2L)) (Int (1L)) true
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 (Int ((-24L))) (Int (100L)) (Int (100000L)) false
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 (Int (200L)) (Int (199L)) (Int (199L)) false
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 (Int (50001L)) (Int (1000000001L)) (Int (1000000001L)) false
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 (Int (2L)) (Int (3L)) (Int (2L)) false
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 (Int (50001L)) (Int (1L)) (Int (2L)) false
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 (Int ((-1L))) (Int (0L)) (Int ((-1L))) true
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 (Int ((-24L))) (Int ((-4L))) (Int ((-5L))) false
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 (Int (1000000000L)) (Int ((-25L))) (Int ((-3L))) false
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 (Int (200L)) (Int (198L)) (Int (199L)) false
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 (Int (20L)) (Int (100L)) (Int ((-1L))) false
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 (Int (10L)) (Int (1000000002L)) (Int (10L)) false
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 (Int (1000000001L)) (Int (300L)) (Int ((-4L))) false
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 (Int ((-25L))) (Int (100L)) (Int ((-1L))) false
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 (Int (200L)) (Int (101L)) (Int ((-3L))) false
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 (Int (101L)) (Int (200L)) (Int (300L)) false
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 (Int ((-4L))) (Int (199L)) (Int ((-6L))) false
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 (Int (1000000000L)) (Int (50000L)) (Int (1000000000L)) false
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 (Int ((-5L))) (Int ((-15L))) (Int ((-15L))) false
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 (Int (1000000001L)) (Int (19L)) (Int (1000000001L)) false
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 (Int ((-10L))) (Int ((-2L))) (Int ((-3L))) false
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 (Int (1000000001L)) (Int ((-5L))) (Int (1000000000L)) false
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 (Float (143.7)) (Float (151.59643597863078)) (Float (136.0442877868332)) false
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 (Int (11L)) (Int (10L)) (Int (10L)) false
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 (Int (50001L)) (Int (99L)) (Int ((-6L))) false
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 (Int ((-999999999L))) (Int (1000000000L)) (Int ((-999999999L))) false
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 (Int ((-49999L))) (Int ((-4L))) (Int ((-5L))) false
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 (Int (10L)) (Int ((-7L))) (Int ((-6L))) false
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 (Int (19L)) (Int ((-6L))) (Int (19L)) false
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 (Int ((-2L))) (Int ((-4L))) (Int ((-3L))) false
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 (Int (21L)) (Int (21L)) (Int (20L)) false
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 (Int (10L)) (Int (20L)) (Int (200L)) false
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 (Int (200L)) (Int (200L)) (Int ((-20L))) false
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 (Int (1000000000L)) (Int (0L)) (Int (0L)) false
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 (Int (11L)) (Int ((-1L))) (Int ((-21L))) false
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 (Int ((-20L))) (Float (136.0442877868332)) (Float (136.0442877868332)) false
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 (Int (201L)) (Int (50001L)) (Int (300L)) false
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 (Int (0L)) (Int (0L)) (Int (300L)) false
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 (Int (1000000001L)) (Int (0L)) (Int ((-5L))) false
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 (Int (1000000000L)) (Int ((-21L))) (Int ((-2L))) false
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 (Int ((-49999L))) (Int ((-5L))) (Int (2L)) false
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 (Float (143.7)) (Int (100000L)) (Float (151.59643597863078)) false
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 (Int ((-15L))) (Int ((-15L))) (Int ((-15L))) false
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 (Int (201L)) (Int ((-1L))) (Int ((-1L))) false
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 (Float (143.7)) (Float ((-123.7))) (Float ((-123.7))) false
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 (Int (101L)) (Int (198L)) (Int ((-49999L))) false
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 (Int (1000000000L)) (Int ((-20L))) (Int ((-25L))) false
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 (Int (3L)) (Int (11L)) (Int ((-6L))) false
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 (Int ((-49999L))) (Int ((-6L))) (Int (2L)) false
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 (Int (1L)) (Int (1000000000L)) (Int (1000000001L)) true
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 (Int (2L)) (Int (20L)) (Int (2L)) false
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 (Int (1000000000L)) (Int (999999999L)) (Int (1000000000L)) false
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 (Int ((-6L))) (Int ((-5L))) (Int ((-5L))) false
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 (Int (1000000001L)) (Int (3L)) (Int (1000000000L)) false
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 (Int ((-49999L))) (Int (22L)) (Int (2L)) false
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 (Int ((-4L))) (Int ((-4L))) (Int (198L)) false
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 (Int (11L)) (Int ((-15L))) (Int (10L)) false
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 (Int ((-2L))) (Int (200L)) (Int ((-2L))) false
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 (Int (3L)) (Int (2L)) (Int (1000000000L)) false
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 (Int ((-25L))) (Int ((-7L))) (Int (200L)) false
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 (Int (1L)) (Int (0L)) (Int (300L)) false
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 (Int (11L)) (Int ((-2L))) (Int (11L)) false
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 (Int (100000L)) (Int ((-2L))) (Int (1000000001L)) false
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 (Int (50001L)) (Int (10L)) (Int (11L)) false
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 (Int (1000000000L)) (Int (50001L)) (Int (1000000001L)) false
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 (Int (100L)) (Int (50001L)) (Int (1000000001L)) false
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 (Int (10L)) (Int (22L)) (Int ((-7L))) false
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 (Int (19L)) (Int (10L)) (Int ((-50000L))) false
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 (Int (20L)) (Int (19L)) (Int (20L)) false
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 (Int (10L)) (Int (20L)) (Int ((-21L))) false
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 (Int (1000000002L)) (Int (1000000001L)) (Int (0L)) false
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 (Int ((-6L))) (Int (50001L)) (Int (50001L)) false
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 (Int (50000L)) (Int ((-7L))) (Int (50000L)) false
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 (Int (1000000002L)) (Int ((-4L))) (Int (1000000002L)) false
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 (Int (201L)) (Int (50000L)) (Int (201L)) false
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 (Int (1000000000L)) (Int (200L)) (Int (200L)) false
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 (Int ((-5L))) (Int (20L)) (Int ((-5L))) false
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 (Int (11L)) (Int ((-7L))) (Int ((-6L))) false
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 (Int (20L)) (Int (1L)) (Int (19L)) true
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 (Int (20L)) (Int ((-24L))) (Int ((-7L))) false
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 (Int ((-14L))) (Int ((-15L))) (Int ((-15L))) false
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 (Int (1000000000L)) (Int (1L)) (Int (0L)) false
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 (Int ((-5L))) (Int (99999L)) (Int ((-3L))) false
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 (Int (2L)) (Int ((-6L))) (Int ((-6L))) false
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 (Int (19L)) (Int ((-50000L))) (Int (1000000002L)) false
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 (Int (10L)) (Int (100L)) (Int ((-1L))) false
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 (Int (1000000002L)) (Int (101L)) (Int (1000000001L)) false
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 (Int ((-27L))) (Int (201L)) (Int ((-4L))) false
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 (Int (300L)) (Int (100000L)) (Int (10L)) false
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 (Int ((-9L))) (Int ((-25L))) (Int ((-9L))) false
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 (Int ((-5L))) (Int ((-5L))) (Int ((-3L))) false
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 (Int (1L)) (Int (1000000001L)) (Int (1L)) false
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 (Int ((-4L))) (Int ((-5L))) (Int (2L)) false
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 (Int ((-3L))) (Int (10L)) (Int ((-4L))) false
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 (Int ((-20L))) (Int ((-3L))) (Int (0L)) false
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 (Int (1L)) (Int ((-10L))) (Int ((-6L))) false
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 (Float (151.59643597863078)) (Float ((-124.59665163665338))) (Int ((-20L))) false
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 (Int (20L)) (Int ((-2L))) (Int ((-2L))) false
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 (Int (11L)) (Int ((-49999L))) (Int ((-4L))) false
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 (Int (1000000000L)) (Int ((-3L))) (Int ((-2L))) false
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 (Int (201L)) (Int (300L)) (Int ((-3L))) false
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 (Int ((-4L))) (Int ((-5L))) (Int (198L)) false
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 (Int ((-2L))) (Int (0L)) (Int ((-1L))) false
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 (Int (10L)) (Int (10L)) (Int (300L)) false
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 (Int (2L)) (Int (21L)) (Int (2L)) false
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 (Int (1L)) (Int (0L)) (Int ((-25L))) false
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 (Int ((-6L))) (Int ((-7L))) (Int ((-6L))) false
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 (Int (10L)) (Int ((-7L))) (Int (10L)) false
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 (Int (100000L)) (Int (50000L)) (Int ((-14L))) false
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 (Int (1000000001L)) (Int ((-15L))) (Int ((-5L))) false
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 (Int ((-10L))) (Int ((-2L))) (Int ((-2L))) false
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 (Int ((-3L))) (Int ((-2L))) (Int (101L)) false
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 (Int (1000000000L)) (Int ((-20L))) (Int (198L)) false
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 (Int (50000L)) (Int (301L)) (Int ((-21L))) false
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 (Int (300L)) (Int (300L)) (Int ((-2L))) false
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 (Int ((-50000L))) (Int (19L)) (Int ((-15L))) false
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 (Int (50000L)) (Int (99L)) (Int (2L)) false
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 (Int (100L)) (Int ((-2L))) (Int (100L)) false
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 (Int ((-49999L))) (Int (99L)) (Int ((-50000L))) false
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 (Int ((-24L))) (Int ((-14L))) (Int (300L)) false
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 (Int ((-9L))) (Int (200L)) (Int (0L)) false
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 (Int ((-6L))) (Int (50000L)) (Int (50001L)) false
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 (Int (0L)) (Int (21L)) (Int (20L)) false
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 (Int ((-6L))) (Int (20L)) (Int (0L)) false
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 (Int (50001L)) (Int (1000000002L)) (Int (1000000001L)) false
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 (Int (1000000001L)) (Int (1L)) (Int (0L)) false
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 (Int ((-4L))) (Int (21L)) (Int ((-5L))) false
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 (Int (10L)) (Int ((-7L))) (Int ((-7L))) false
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 (Int ((-3L))) (Int ((-6L))) (Int ((-5L))) false
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 (Int ((-15L))) (Int ((-5L))) (Int (10L)) true
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 (Int ((-4L))) (Int (20L)) (Int ((-4L))) false
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 (Int (100000L)) (Int (100L)) (Int ((-15L))) false
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 (Int ((-6L))) (Int (50001L)) (Int (50002L)) false
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 (Int (1000000000L)) (Int (300L)) (Int ((-26L))) false
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 (Int ((-25L))) (Int (1000000000L)) (Int (1000000000L)) false
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 (Int ((-5L))) (Int (10L)) (Int ((-15L))) true
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 (Int ((-20L))) (Int ((-7L))) (Int (200L)) false
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 (Int (20L)) (Int ((-6L))) (Int (20L)) false
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 (Int ((-21L))) (Int ((-5L))) (Int ((-2L))) false
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 (Int (20L)) (Int (100000L)) (Int (19L)) false
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 (Int (2L)) (Int (2L)) (Int (3L)) false
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 (Int (1000000001L)) (Int (10L)) (Int ((-6L))) false
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 (Int (999999998L)) (Int (2L)) (Int (1000000002L)) false
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 (Int (9L)) (Int (10L)) (Int (10L)) false
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 (Int ((-49999L))) (Int (21L)) (Int (2L)) false
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 (Int (1000000001L)) (Int (1000000002L)) (Int (1000000001L)) false
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 (Int (11L)) (Int ((-3L))) (Int (10L)) false
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 (Int (20L)) (Int (19L)) (Int ((-7L))) false
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 (Int (50002L)) (Int ((-4L))) (Int ((-3L))) false
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 (Int (300L)) (Int (100000L)) (Int (300L)) false
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 (Int (99L)) (Int ((-24L))) (Int ((-7L))) false
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 (Int (20L)) (Int ((-6L))) (Int (21L)) false
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 (Int ((-24L))) (Int (21L)) (Int (100L)) false
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 (Int (100L)) (Int (300L)) (Int ((-3L))) false
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 (Int (201L)) (Int (201L)) (Int (300L)) false
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 (Int ((-3L))) (Int ((-20L))) (Int ((-20L))) false
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 (Int ((-50000L))) (Int ((-21L))) (Int ((-3L))) false
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 (Int (3L)) (Int (2L)) (Int (0L)) false
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 (Int (1000000000L)) (Int (50001L)) (Int (50002L)) false
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 (Int (101L)) (Int (200L)) (Int (100L)) false
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 (Int (201L)) (Int (100L)) (Int (201L)) false
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 (Int ((-1L))) (Int (0L)) (Int ((-7L))) false
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 (Int (10L)) (Int (300L)) (Int (10L)) false
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 (Int (9L)) (Int (999999998L)) (Int ((-5L))) false
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 (Int ((-5L))) (Int ((-6L))) (Int ((-4L))) false
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 (Int (999999998L)) (Int ((-2L))) (Int (200L)) false
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 (Int (1L)) (Int (1L)) (Int ((-25L))) false
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 (Int (1L)) (Int (1L)) (Int (2L)) true
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 (Int ((-4L))) (Int ((-3L))) (Int ((-4L))) false
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 (Int ((-27L))) (Int (1000000001L)) (Int (0L)) false
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 (Int (1000000002L)) (Int (19L)) (Int (1000000002L)) false
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 (Int (11L)) (Int (11L)) (Int (11L)) false
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 (Int (1000000002L)) (Int (1000000001L)) (Int (19L)) false
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 (Int ((-1L))) (Int (200L)) (Int ((-7L))) false
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 (Int (100L)) (Int (11L)) (Int (3L)) false
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 (Int ((-14L))) (Int (999999998L)) (Int (200L)) false
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 (Int ((-49999L))) (Int ((-50000L))) (Int (0L)) false
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 (Int (50002L)) (Int (21L)) (Int ((-3L))) false
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 (Int (1000000003L)) (Int (200L)) (Int (1000000001L)) false
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 (Int (1000000002L)) (Int (0L)) (Int (1000000001L)) false
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 (Int (1L)) (Int (11L)) (Int (11L)) false
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 (Int ((-3L))) (Int (200L)) (Int ((-3L))) false
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 (Int (21L)) (Int (20L)) (Int ((-2L))) false
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 (Int (0L)) (Int (300L)) (Int (301L)) false
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 (Int ((-24L))) (Int (2L)) (Int (2L)) false
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 (Float (143.7)) (Int ((-49999L))) (Float (143.7)) false
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 (Int (19L)) (Int (100L)) (Int (100L)) false
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 (Int (1000000001L)) (Int (201L)) (Int ((-6L))) false
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 (Int (199L)) (Int ((-7L))) (Int ((-6L))) false
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 (Int ((-5L))) (Int (2L)) (Int ((-4L))) false
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 (Int ((-25L))) (Int ((-6L))) (Int (1L)) false
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 (Int ((-7L))) (Int (199L)) (Int (199L)) false
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 (Int ((-2L))) (Int (0L)) (Int (0L)) false
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 (Int ((-15L))) (Int ((-5L))) (Int ((-5L))) false
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 (Float (143.7)) (Float (143.08000353404876)) (Float (143.08000353404876)) false
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 (Int (2L)) (Int ((-6L))) (Int ((-20L))) false
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 (Int (1000000003L)) (Int (1000000001L)) (Int (19L)) false
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 (Int (1L)) (Int ((-15L))) (Int (300L)) false
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 (Int ((-6L))) (Int (1000000001L)) (Int ((-6L))) false
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 (Int (50001L)) (Int (50001L)) (Int (1000000000L)) false
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 (Int (11L)) (Int (199L)) (Int (19L)) false
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 (Int (9L)) (Int (1000000001L)) (Int (0L)) false
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 (Int ((-2L))) (Int ((-1L))) (Int (1L)) true
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 (Int (19L)) (Int (999999998L)) (Int (200L)) false
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 (Int (300L)) (Int (50000L)) (Int (300L)) false
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 (Int (50000L)) (Int ((-8L))) (Int (50000L)) false
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 (Int ((-14L))) (Int ((-4L))) (Int ((-5L))) false
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 (Int (20L)) (Int ((-2L))) (Int (20L)) false
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 (Int (1000000001L)) (Int ((-1L))) (Int (1L)) false
    printfn "ok 949 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 950 (Int ((-5L))) (Int (99999L)) (Int (100000L)) false
    printfn "ok 950 HEP_OK_TOKEN"
    check 951 (Int ((-49999L))) (Int ((-49999L))) (Int ((-49999L))) false
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 (Int ((-2L))) (Int ((-25L))) (Int (50000L)) false
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 (Int (1L)) (Int (0L)) (Int ((-24L))) false
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 (Int ((-50000L))) (Int (1000000000L)) (Int ((-25L))) false
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 (Int (3L)) (Int (1000000000L)) (Int (3L)) false
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 (Int ((-1L))) (Int (99L)) (Int ((-1L))) false
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 (Int ((-4L))) (Int (21L)) (Int ((-4L))) false
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 (Float (109.64177492880286)) (Float (151.59643597863078)) (Float (136.0442877868332)) false
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 (Int ((-49999L))) (Int (10L)) (Int (10L)) false
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 (Int ((-15L))) (Int (100L)) (Int ((-24L))) false
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 (Int (100L)) (Int ((-24L))) (Int (99L)) false
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 (Int ((-14L))) (Int (50002L)) (Int ((-1L))) false
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 (Int (10L)) (Int (100L)) (Int ((-16L))) false
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 (Int ((-24L))) (Int (11L)) (Int (2L)) false
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 (Int ((-25L))) (Int (300L)) (Int (50000L)) false
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 (Int ((-21L))) (Int ((-20L))) (Int ((-9L))) false
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 (Int (19L)) (Int (19L)) (Int (19L)) false
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 (Int ((-999999999L))) (Int (21L)) (Int (50000L)) false
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 (Int (1000000000L)) (Int (200L)) (Int (199L)) false
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 (Int (1000000000L)) (Int (999999999L)) (Int (1000000001L)) false
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 (Int (50000L)) (Int (50000L)) (Int (50000L)) false
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 (Int ((-8L))) (Int (200L)) (Int (0L)) false
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 (Int (1000000001L)) (Int (2L)) (Int (3L)) false
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 (Int (100000L)) (Int (0L)) (Int (50000L)) false
    printfn "ok 974 HEP_OK_TOKEN"
    check 975 (Int (1L)) (Int (300L)) (Int (1L)) false
    printfn "ok 975 HEP_OK_TOKEN"
    check 976 (Int ((-3L))) (Int (1L)) (Int (50001L)) false
    printfn "ok 976 HEP_OK_TOKEN"
    check 977 (Int (11L)) (Int (20L)) (Int (2L)) false
    printfn "ok 977 HEP_OK_TOKEN"
    check 978 (Int (10L)) (Int (10L)) (Int (10L)) false
    printfn "ok 978 HEP_OK_TOKEN"
    check 979 (Int ((-3L))) (Int (11L)) (Int ((-5L))) false
    printfn "ok 979 HEP_OK_TOKEN"
    check 980 (Int (101L)) (Int ((-14L))) (Int (101L)) false
    printfn "ok 980 HEP_OK_TOKEN"
    check 981 (Int (9L)) (Int (21L)) (Int (20L)) false
    printfn "ok 981 HEP_OK_TOKEN"
    check 982 (Int (1000000001L)) (Int (50000L)) (Int (1000000000L)) false
    printfn "ok 982 HEP_OK_TOKEN"
    check 983 (Int (299L)) (Int ((-8L))) (Int (301L)) false
    printfn "ok 983 HEP_OK_TOKEN"
    check 984 (Int ((-2L))) (Int ((-25L))) (Int (50001L)) false
    printfn "ok 984 HEP_OK_TOKEN"
    check 985 (Int ((-5L))) (Int ((-6L))) (Int (2L)) false
    printfn "ok 985 HEP_OK_TOKEN"
    check 986 (Int (1L)) (Int (2L)) (Int ((-4L))) false
    printfn "ok 986 HEP_OK_TOKEN"
    check 987 (Int ((-25L))) (Int (3L)) (Int (2L)) false
    printfn "ok 987 HEP_OK_TOKEN"
    check 988 (Int (50000L)) (Int (2L)) (Int (2L)) false
    printfn "ok 988 HEP_OK_TOKEN"
    check 989 (Int ((-21L))) (Int (1000000000L)) (Int (3L)) false
    printfn "ok 989 HEP_OK_TOKEN"
    check 990 (Int (19L)) (Int (3L)) (Int (21L)) false
    printfn "ok 990 HEP_OK_TOKEN"
    check 991 (Int (201L)) (Int (201L)) (Int (201L)) false
    printfn "ok 991 HEP_OK_TOKEN"
    check 992 (Int ((-5L))) (Int ((-20L))) (Int ((-6L))) false
    printfn "ok 992 HEP_OK_TOKEN"
    check 993 (Int (20L)) (Int (0L)) (Int ((-1L))) false
    printfn "ok 993 HEP_OK_TOKEN"
    check 994 (Int ((-4L))) (Int ((-1L))) (Int (100000L)) false
    printfn "ok 994 HEP_OK_TOKEN"
    check 995 (Int ((-24L))) (Int ((-50000L))) (Int ((-5L))) false
    printfn "ok 995 HEP_OK_TOKEN"
    check 996 (Int (0L)) (Int ((-25L))) (Int (1000000001L)) false
    printfn "ok 996 HEP_OK_TOKEN"
    check 997 (Int ((-9L))) (Int ((-24L))) (Int (100L)) false
    printfn "ok 997 HEP_OK_TOKEN"
    check 998 (Int (0L)) (Int (0L)) (Int (198L)) false
    printfn "ok 998 HEP_OK_TOKEN"
    check 999 (Int ((-9L))) (Int (100L)) (Int ((-9L))) false
    printfn "ok 999 HEP_OK_TOKEN"
    ()

let chunk0020 () =
    check 1000 (Int (301L)) (Int (50001L)) (Int (50002L)) false
    printfn "ok 1000 HEP_OK_TOKEN"
    check 1001 (Int (11L)) (Int ((-20L))) (Int (2L)) false
    printfn "ok 1001 HEP_OK_TOKEN"
    check 1002 (Int (101L)) (Int (101L)) (Int (101L)) false
    printfn "ok 1002 HEP_OK_TOKEN"
    check 1003 (Int (1000000001L)) (Int (2L)) (Int (2L)) false
    printfn "ok 1003 HEP_OK_TOKEN"
    check 1004 (Int ((-8L))) (Int (1000000002L)) (Int (1000000001L)) false
    printfn "ok 1004 HEP_OK_TOKEN"
    check 1005 (Int ((-999999999L))) (Int ((-25L))) (Int ((-10L))) false
    printfn "ok 1005 HEP_OK_TOKEN"
    check 1006 (Int (19L)) (Int (301L)) (Int ((-14L))) false
    printfn "ok 1006 HEP_OK_TOKEN"
    check 1007 (Int (101L)) (Int (300L)) (Int ((-15L))) false
    printfn "ok 1007 HEP_OK_TOKEN"
    check 1008 (Int ((-7L))) (Int ((-5L))) (Int ((-5L))) false
    printfn "ok 1008 HEP_OK_TOKEN"
    check 1009 (Int ((-10L))) (Int (100L)) (Int ((-2L))) false
    printfn "ok 1009 HEP_OK_TOKEN"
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
