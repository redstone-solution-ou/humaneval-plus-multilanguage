module Test

open System
open Solution

let check (c: int) (s: string) (n: int64) (expected: int64) : unit =
    let result = fruitDistribution s n
    if result <> expected then
        failwithf "case %d: fruitDistribution %A %d returned %d, expected %d" c s n result expected

let chunk0000 () =
    check 0 "5 apples and 6 oranges" (19L) (8L)
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 "5 apples and 6 oranges" (21L) (10L)
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 "0 apples and 1 oranges" (3L) (2L)
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 "1 apples and 0 oranges" (3L) (2L)
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 "2 apples and 3 oranges" (100L) (95L)
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 "2 apples and 3 oranges" (5L) (0L)
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 "1 apples and 100 oranges" (120L) (19L)
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 "10 apples and 20 oranges" (50L) (20L)
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 "3 apples and 4 oranges" (9L) (2L)
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 "7 apples and 8 oranges" (30L) (15L)
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 "2 apples and 0 oranges" (5L) (3L)
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 "0 apples and 0 oranges" (10L) (10L)
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 "0 apples and 1 oranges" (1L) (0L)
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 "10 apples and 0 oranges" (15L) (5L)
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 "3 apples and 5 oranges" (12L) (4L)
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 "5 apples and 5 oranges" (12L) (2L)
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 "8 apples and 2 oranges" (15L) (5L)
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 "2 apples and 0 oranges" (12L) (10L)
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 "2 apples and 0 oranges" (30L) (28L)
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 "0 apples and 0 oranges" (9L) (9L)
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 "0 apples and 1 oranges" (50L) (49L)
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 "0 apples and 1 oranges" (15L) (14L)
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 "0 apples and 1 oranges" (14L) (13L)
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 "0 apples and 0 oranges" (30L) (30L)
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 "0 apples and 1 oranges" (10L) (9L)
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 "0 apples and 1 oranges" (12L) (11L)
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 "10 apples and 20 oranges" (30L) (0L)
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 "2 apples and 0 oranges" (13L) (11L)
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 "3 apples and 4 oranges" (30L) (23L)
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 "8 apples and 2 oranges" (10L) (0L)
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 "0 apples and 1 oranges" (2L) (1L)
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 "10 apples and 20 oranges" (51L) (21L)
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 "3 apples and 5 oranges" (10L) (2L)
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 "5 apples and 5 oranges" (15L) (5L)
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 "0 apples and 1 oranges" (9L) (8L)
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 "0 apples and 1 oranges" (8L) (7L)
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 "0 apples and 1 oranges" (13L) (12L)
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 "0 apples and 0 oranges" (1L) (1L)
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 "7 apples and 8 oranges" (15L) (0L)
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 "3 apples and 5 oranges" (51L) (43L)
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 "3 apples and 4 oranges" (8L) (1L)
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 "3 apples and 5 oranges" (13L) (5L)
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 "0 apples and 1 oranges" (51L) (50L)
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 "2 apples and 0 oranges" (11L) (9L)
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 "10 apples and 0 oranges" (30L) (20L)
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 "2 apples and 0 oranges" (14L) (12L)
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 "0 apples and 0 oranges" (29L) (29L)
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 "10 apples and 20 oranges" (52L) (22L)
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 "0 apples and 1 oranges" (4L) (3L)
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 "2 apples and 0 oranges" (50L) (48L)
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 "2 apples and 0 oranges" (51L) (49L)
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 "0 apples and 1 oranges" (11L) (10L)
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 "5 apples and 5 oranges" (11L) (1L)
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 "2 apples and 0 oranges" (52L) (50L)
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 "3 apples and 4 oranges" (12L) (5L)
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 "3 apples and 4 oranges" (10L) (3L)
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 "10 apples and 0 oranges" (29L) (19L)
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 "2 apples and 0 oranges" (3L) (1L)
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 "2 apples and 0 oranges" (6L) (4L)
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 "3 apples and 5 oranges" (9L) (1L)
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 "2 apples and 0 oranges" (29L) (27L)
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 "2 apples and 0 oranges" (8L) (6L)
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 "0 apples and 0 oranges" (12L) (12L)
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 "2 apples and 0 oranges" (10L) (8L)
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 "3 apples and 5 oranges" (14L) (6L)
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 "2 apples and 0 oranges" (9L) (7L)
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 "5 apples and 5 oranges" (13L) (3L)
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 "0 apples and 0 oranges" (15L) (15L)
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 "3 apples and 4 oranges" (13L) (6L)
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 "0 apples and 0 oranges" (14L) (14L)
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 "0 apples and 0 oranges" (0L) (0L)
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 "3 apples and 4 oranges" (50L) (43L)
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 "2 apples and 0 oranges" (15L) (13L)
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 "10 apples and 5 oranges" (20L) (5L)
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 "3 apples and 7 oranges" (15L) (5L)
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 "15 apples and 8 oranges" (30L) (7L)
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 "24 apples and 18 oranges" (50L) (8L)
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 "50 apples and 50 oranges" (100L) (0L)
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 "100 apples and 100 oranges" (200L) (0L)
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 "1 apples and 99 oranges" (105L) (5L)
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 "99 apples and 1 oranges" (105L) (5L)
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 "20 apples and 0 oranges" (25L) (5L)
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 "1 apples and 99 oranges" (100L) (0L)
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 "99 apples and 1 oranges" (104L) (4L)
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 "20 apples and 0 oranges" (199L) (179L)
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 "50 apples and 50 oranges" (199L) (99L)
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 "1 apples and 99 oranges" (199L) (99L)
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 "50 apples and 50 oranges" (200L) (100L)
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 "20 apples and 0 oranges" (198L) (178L)
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 "24 apples and 18 oranges" (105L) (63L)
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 "24 apples and 18 oranges" (100L) (58L)
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 "99 apples and 1 oranges" (106L) (6L)
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 "3 apples and 7 oranges" (20L) (10L)
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 "3 apples and 7 oranges" (25L) (15L)
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 "1 apples and 99 oranges" (104L) (4L)
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 "97 apples and 1 oranges" (198L) (100L)
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 "97 apples and 1 oranges" (105L) (7L)
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 "20 apples and 0 oranges" (26L) (6L)
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 "3 apples and 7 oranges" (198L) (188L)
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 "50 apples and 50 oranges" (105L) (5L)
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 "20 apples and 0 oranges" (197L) (177L)
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 "50 apples and 50 oranges" (106L) (6L)
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 "50 apples and 50 oranges" (104L) (4L)
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 "15 apples and 8 oranges" (198L) (175L)
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 "0 apples and 0 oranges" (11L) (11L)
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 "24 apples and 18 oranges" (106L) (64L)
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 "1 apples and 99 oranges" (103L) (3L)
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 "99 apples and 1 oranges" (103L) (3L)
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 "1 apples and 99 oranges" (197L) (97L)
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 "99 apples and 1 oranges" (198L) (98L)
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 "97 apples and 1 oranges" (200L) (102L)
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 "50 apples and 50 oranges" (103L) (3L)
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 "0 apples and 0 oranges" (199L) (199L)
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 "15 apples and 8 oranges" (26L) (3L)
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 "24 apples and 18 oranges" (49L) (7L)
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 "15 apples and 8 oranges" (106L) (83L)
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 "20 apples and 0 oranges" (99L) (79L)
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 "99 apples and 1 oranges" (197L) (97L)
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 "3 apples and 7 oranges" (21L) (11L)
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 "3 apples and 7 oranges" (103L) (93L)
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 "3 apples and 7 oranges" (101L) (91L)
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 "24 apples and 18 oranges" (51L) (9L)
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 "100 apples and 100 oranges" (201L) (1L)
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 "20 apples and 0 oranges" (50L) (30L)
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 "99 apples and 1 oranges" (199L) (99L)
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 "20 apples and 0 oranges" (200L) (180L)
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 "0 apples and 0 oranges" (106L) (106L)
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 "97 apples and 1 oranges" (199L) (101L)
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 "3 apples and 7 oranges" (16L) (6L)
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 "20 apples and 0 oranges" (27L) (7L)
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 "50 apples and 50 oranges" (101L) (1L)
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 "97 apples and 1 oranges" (100L) (2L)
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 "1 apples and 99 oranges" (106L) (6L)
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 "0 apples and 0 oranges" (197L) (197L)
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 "20 apples and 0 oranges" (107L) (87L)
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 "10 apples and 5 oranges" (21L) (6L)
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 "1 apples and 99 oranges" (196L) (96L)
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 "24 apples and 18 oranges" (104L) (62L)
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 "99 apples and 1 oranges" (102L) (2L)
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 "20 apples and 0 oranges" (30L) (10L)
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 "1 apples and 99 oranges" (101L) (1L)
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 "97 apples and 1 oranges" (107L) (9L)
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 "50 apples and 50 oranges" (102L) (2L)
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 "24 apples and 18 oranges" (99L) (57L)
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 "15 apples and 8 oranges" (197L) (174L)
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 "97 apples and 1 oranges" (201L) (103L)
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 "15 apples and 8 oranges" (105L) (82L)
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 "15 apples and 8 oranges" (100L) (77L)
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 "15 apples and 8 oranges" (28L) (5L)
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 "0 apples and 0 oranges" (198L) (198L)
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 "0 apples and 0 oranges" (50L) (50L)
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 "24 apples and 118 oranges" (198L) (56L)
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 "97 apples and 1 oranges" (103L) (5L)
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 "10 apples and 5 oranges" (51L) (36L)
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 "20 apples and 0 oranges" (104L) (84L)
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 "24 apples and 118 oranges" (199L) (57L)
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 "20 apples and 0 oranges" (31L) (11L)
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 "15 apples and 8 oranges" (107L) (84L)
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 "10 apples and 5 oranges" (30L) (15L)
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 "3 apples and 7 oranges" (106L) (96L)
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 "20 apples and 0 oranges" (106L) (86L)
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 "24 apples and 18 oranges" (48L) (6L)
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 "20 apples and 0 oranges" (48L) (28L)
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 "1 apples and 99 oranges" (107L) (7L)
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 "20 apples and 0 oranges" (101L) (81L)
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 "0 apples and 0 oranges" (200L) (200L)
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 "15 apples and 8 oranges" (49L) (26L)
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 "1 apples and 99 oranges" (198L) (98L)
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 "50 apples and 50 oranges" (197L) (97L)
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 "10 apples and 5 oranges" (199L) (184L)
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 "3 apples and 7 oranges" (197L) (187L)
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 "20 apples and 0 oranges" (196L) (176L)
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 "3 apples and 7 oranges" (12L) (2L)
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 "3 apples and 7 oranges" (26L) (16L)
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 "0 apples and 0 oranges" (25L) (25L)
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 "3 apples and 7 oranges" (10L) (0L)
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 "15 apples and 8 oranges" (199L) (176L)
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 "99 apples and 1 oranges" (101L) (1L)
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 "10 apples and 5 oranges" (15L) (0L)
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 "15 apples and 8 oranges" (196L) (173L)
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 "3 apples and 7 oranges" (22L) (12L)
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 "97 apples and 1 oranges" (104L) (6L)
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 "24 apples and 118 oranges" (196L) (54L)
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 "1 apples and 99 oranges" (102L) (2L)
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 "97 apples and 1 oranges" (196L) (98L)
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 "24 apples and 18 oranges" (98L) (56L)
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 "20 apples and 0 oranges" (105L) (85L)
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 "20 apples and 0 oranges" (102L) (82L)
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 "99 apples and 1 oranges" (200L) (100L)
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 "24 apples and 11 oranges" (49L) (14L)
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 "97 apples and 1 oranges" (197L) (99L)
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 "24 apples and 118 oranges" (197L) (55L)
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 "20 apples and 0 oranges" (28L) (8L)
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 "0 apples and 0 oranges" (49L) (49L)
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 "0 apples and 0 oranges" (99L) (99L)
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 "20 apples and 0 oranges" (201L) (181L)
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 "3 apples and 7 oranges" (105L) (95L)
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 "10 apples and 5 oranges" (28L) (13L)
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 "3 apples and 7 oranges" (27L) (17L)
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 "3 apples and 7 oranges" (28L) (18L)
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 "15 apples and 8 oranges" (104L) (81L)
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 "24 apples and 18 oranges" (199L) (157L)
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 "15 apples and 8 oranges" (48L) (25L)
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 "0 apples and 0 oranges" (20L) (20L)
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 "24 apples and 18 oranges" (196L) (154L)
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 "24 apples and 18 oranges" (195L) (153L)
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 "24 apples and 18 oranges" (103L) (61L)
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 "15 apples and 8 oranges" (99L) (76L)
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 "3 apples and 7 oranges" (104L) (94L)
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 "10 apples and 5 oranges" (27L) (12L)
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 "24 apples and 18 oranges" (97L) (55L)
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 "99 apples and 1 oranges" (196L) (96L)
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 "10 apples and 5 oranges" (101L) (86L)
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 "15 apples and 8 oranges" (103L) (80L)
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 "24 apples and 11 oranges" (107L) (72L)
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 "15 apples and 8 oranges" (108L) (85L)
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 "50 apples and 50 oranges" (201L) (101L)
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 "10 apples and 5 oranges" (29L) (14L)
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 "0 apples and 0 oranges" (105L) (105L)
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 "0 apples and 0 oranges" (104L) (104L)
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 "10 apples and 5 oranges" (105L) (90L)
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 "3 apples and 7 oranges" (17L) (7L)
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 "3 apples and 7 oranges" (14L) (4L)
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 "10 apples and 5 oranges" (104L) (89L)
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 "3 apples and 7 oranges" (29L) (19L)
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 "1 apples and 9 oranges" (105L) (95L)
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 "15 apples and 8 oranges" (31L) (8L)
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 "1 apples and 9 oranges" (31L) (21L)
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 "0 apples and 0 oranges" (100L) (100L)
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 "3 apples and 7 oranges" (99L) (89L)
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 "15 apples and 8 oranges" (32L) (9L)
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 "1 apples and 9 oranges" (104L) (94L)
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 "1 apples and 9 oranges" (28L) (18L)
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 "1 apples and 9 oranges" (49L) (39L)
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 "10 apples and 5 oranges" (106L) (91L)
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 "3 apples and 7 oranges" (31L) (21L)
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 "0 apples and 0 oranges" (31L) (31L)
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 "1 apples and 9 oranges" (29L) (19L)
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 "0 apples and 0 oranges" (28L) (28L)
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 "10 apples and 5 oranges" (19L) (4L)
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 "1 apples and 9 oranges" (50L) (40L)
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 "99 apples and 1 oranges" (201L) (101L)
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 "10 apples and 5 oranges" (22L) (7L)
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 "3 apples and 7 oranges" (18L) (8L)
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 "1 apples and 9 oranges" (27L) (17L)
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 "20 apples and 0 oranges" (100L) (80L)
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 "0 apples and 0 oranges" (17L) (17L)
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 "0 apples and 0 oranges" (101L) (101L)
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 "1 apples and 9 oranges" (14L) (4L)
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 "1 apples and 9 oranges" (11L) (1L)
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 "0 apples and 0 oranges" (22L) (22L)
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 "1 apples and 9 oranges" (101L) (91L)
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 "91 apples and 9 oranges" (105L) (5L)
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 "10 apples and 5 oranges" (25L) (10L)
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 "0 apples and 0 oranges" (16L) (16L)
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 "1 apples and 9 oranges" (103L) (93L)
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 "3 apples and 7 oranges" (19L) (9L)
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 "03 apples and 7 oranges" (19L) (9L)
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 "1 apples and 9 oranges" (20L) (10L)
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 "10 apples and 5 oranges" (31L) (16L)
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 "10 apples and 5 oranges" (16L) (1L)
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 "3 apples and 7 oranges" (30L) (20L)
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 "0 apples and 0 oranges" (18L) (18L)
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 "1 apples and 9 oranges" (26L) (16L)
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 "0 apples and 0 oranges" (103L) (103L)
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 "1 apples and 9 oranges" (21L) (11L)
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 "0 apples and 018 oranges" (103L) (85L)
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 "50 apples and 50 oranges" (202L) (102L)
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 "10 apples and 5 oranges" (48L) (33L)
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 "1 apples and 9 oranges" (10L) (0L)
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 "1 apples and 9 oranges" (22L) (12L)
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 "10 apples and 5 oranges" (50L) (35L)
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 "0 apples and 018 oranges" (105L) (87L)
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 "0 apples and 0 oranges" (107L) (107L)
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 "0 apples and 018 oranges" (201L) (183L)
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 "1 apples and 9 oranges" (19L) (9L)
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 "15 apples and 8 oranges" (27L) (4L)
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 "1 apples and 9 oranges" (25L) (15L)
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 "10 apples and 5 oranges" (18L) (3L)
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 "03 apples and 7 oranges" (21L) (11L)
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 "10 apples and 5 oranges" (202L) (187L)
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 "0 apples and 0 oranges" (13L) (13L)
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 "1 apples and 9 oranges" (15L) (5L)
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 "0 apples and 0 oranges" (21L) (21L)
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 "20 apples and 0 oranges" (29L) (9L)
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 "0 apples and 018 oranges" (200L) (182L)
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 "0 apples and 018 oranges" (49L) (31L)
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 "1 apples and 9 oranges" (201L) (191L)
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 "0 apples and 0 oranges" (102L) (102L)
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 "0 apples and 018 oranges" (99L) (81L)
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 "91 apples and 9 oranges" (103L) (3L)
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 "0 apples and 018 oranges" (100L) (82L)
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 "99 apples and 1 oranges" (107L) (7L)
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 "03 apples and 7 oranges" (20L) (10L)
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 "1 apples and 9 oranges" (32L) (22L)
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 "0 apples and 018 oranges" (106L) (88L)
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 "1 apples and 9 oranges" (13L) (3L)
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 "3 apples and 7 oranges" (107L) (97L)
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 "15 apples and 8 oranges" (29L) (6L)
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 "0 apples and 0 oranges" (48L) (48L)
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 "10 apples and 5 oranges" (99L) (84L)
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 "03 apples and 7 oranges" (100L) (90L)
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 "99 apples and 1 oranges" (108L) (8L)
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 "10 apples and 5 oranges" (26L) (11L)
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 "91 apples and 9 oranges" (106L) (6L)
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 "3 apples and 7 oranges" (202L) (192L)
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 "03 apples and 7 oranges" (51L) (41L)
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 "0 apples and 018 oranges" (104L) (86L)
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 "03 apples and 7 oranges" (18L) (8L)
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 "50 apples and 50 oranges" (107L) (7L)
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 "10 apples and 5 oranges" (200L) (185L)
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 "1 apples and 9 oranges" (12L) (2L)
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 "0 apples and 0 oranges" (19L) (19L)
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 "1 apples and 9 oranges" (200L) (190L)
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 "1 apples and 9 oranges" (18L) (8L)
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 "03 apples and 7 oranges" (99L) (89L)
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 "1 apples and 9 oranges" (100L) (90L)
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 "1 apples and 9 oranges" (48L) (38L)
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 "10 apples and 5 oranges" (100L) (85L)
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 "91 apples and 9 oranges" (100L) (0L)
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 "03 apples and 7 oranges" (98L) (88L)
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 "3 apples and 78 oranges" (202L) (121L)
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 "03 apples and 7 oranges" (28L) (18L)
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 "03 apples and 7 oranges" (52L) (42L)
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 "10 apples and 5 oranges" (49L) (34L)
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 "03 apples and 7 oranges" (97L) (87L)
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 "3 apples and 7 oranges" (51L) (41L)
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 "99 apples and 1 oranges" (202L) (102L)
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 "0 apples and 0 oranges" (52L) (52L)
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 "3 apples and 78 oranges" (99L) (18L)
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 "10 apples and 5 oranges" (103L) (88L)
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 "15 apples and 8 oranges" (202L) (179L)
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 "0 apples and 018 oranges" (20L) (2L)
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 "1 apples and 9 oranges" (17L) (7L)
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 "020 apples and 018 oranges" (49L) (11L)
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 "1 apples and 9 oranges" (99L) (89L)
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 "10 apples and 5 oranges" (52L) (37L)
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 "03 apples and 7 oranges" (103L) (93L)
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 "10 apples and 5 oranges" (17L) (2L)
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 "3 apples and 7 oranges" (108L) (98L)
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 "3 apples and 7 oranges" (49L) (39L)
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 "1 apples and 9 oranges" (16L) (6L)
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 "03 apples and 7 oranges" (201L) (191L)
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 "1 apples and 9 oranges" (199L) (189L)
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 "1 apples and 9 oranges" (30L) (20L)
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 "1 apples and 9 oranges" (202L) (192L)
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 "100 apples and 100 oranges" (202L) (2L)
    printfn "ok 346 HEP_OK_TOKEN"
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
    printfn "OK"
    0
