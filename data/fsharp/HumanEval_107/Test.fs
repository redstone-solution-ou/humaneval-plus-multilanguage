module Test

open System
open Solution

let check (c: int) (n: int64) (expected: int64 * int64) : unit =
    let actual = evenOddPalindrome n
    if actual <> expected then
        failwithf "case %d: got %A, expected %A" c actual expected

let chunk0000 () =
    check 0 (123L) (8L, 13L)
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 (12L) (4L, 6L)
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 (3L) (1L, 2L)
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 (63L) (6L, 8L)
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 (25L) (5L, 6L)
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 (19L) (4L, 6L)
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 (9L) (4L, 5L)
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 (1L) (0L, 1L)
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 (1000L) (48L, 60L)
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 (500L) (28L, 30L)
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 (777L) (38L, 48L)
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 (10L) (4L, 5L)
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 (15L) (4L, 6L)
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 (27L) (5L, 6L)
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 (35L) (5L, 7L)
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 (50L) (6L, 7L)
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 (89L) (8L, 9L)
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 (201L) (8L, 20L)
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 (51L) (6L, 7L)
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 (11L) (4L, 6L)
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 (26L) (5L, 6L)
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 (778L) (38L, 48L)
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 (88L) (8L, 9L)
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 (202L) (9L, 20L)
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 (28L) (5L, 6L)
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 (200L) (8L, 20L)
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 (31L) (5L, 6L)
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 (30L) (5L, 6L)
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 (999L) (48L, 60L)
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 (32L) (5L, 6L)
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 (36L) (5L, 7L)
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 (87L) (7L, 9L)
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 (779L) (38L, 48L)
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 (998L) (48L, 59L)
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 (203L) (9L, 20L)
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 (86L) (7L, 9L)
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 (33L) (5L, 7L)
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 (14L) (4L, 6L)
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 (29L) (5L, 6L)
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 (34L) (5L, 7L)
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 (24L) (5L, 6L)
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 (204L) (9L, 20L)
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 (13L) (4L, 6L)
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 (23L) (5L, 6L)
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 (780L) (38L, 48L)
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 (85L) (7L, 9L)
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 (781L) (38L, 48L)
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 (206L) (9L, 20L)
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 (16L) (4L, 6L)
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 (499L) (28L, 30L)
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 (84L) (7L, 9L)
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 (207L) (9L, 20L)
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 (17L) (4L, 6L)
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 (205L) (9L, 20L)
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 (997L) (48L, 59L)
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 (199L) (8L, 20L)
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 (498L) (28L, 30L)
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 (37L) (5L, 7L)
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 (776L) (38L, 47L)
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 (775L) (38L, 47L)
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 (22L) (5L, 6L)
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 (52L) (6L, 7L)
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 (83L) (7L, 9L)
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 (774L) (38L, 47L)
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 (782L) (38L, 48L)
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 (78L) (7L, 9L)
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 (21L) (4L, 6L)
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 (208L) (9L, 20L)
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 (773L) (38L, 47L)
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 (98L) (8L, 9L)
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 (209L) (9L, 20L)
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 (497L) (28L, 30L)
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 (772L) (38L, 47L)
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 (996L) (48L, 59L)
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 (18L) (4L, 6L)
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 (8L) (4L, 4L)
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 (53L) (6L, 7L)
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 (7L) (3L, 4L)
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 (38L) (5L, 7L)
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 (79L) (7L, 9L)
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 (90L) (8L, 9L)
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 (20L) (4L, 6L)
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 (771L) (38L, 47L)
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 (97L) (8L, 9L)
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 (82L) (7L, 9L)
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 (6L) (3L, 3L)
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 (496L) (28L, 30L)
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 (770L) (38L, 47L)
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 (77L) (7L, 9L)
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 (62L) (6L, 8L)
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 (91L) (8L, 9L)
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 (783L) (38L, 48L)
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 (502L) (28L, 30L)
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 (61L) (6L, 8L)
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 (210L) (9L, 20L)
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 (92L) (8L, 9L)
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 (60L) (6L, 8L)
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 (93L) (8L, 9L)
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 (503L) (28L, 30L)
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 (501L) (28L, 30L)
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 (76L) (7L, 8L)
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 (75L) (7L, 8L)
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 (59L) (6L, 8L)
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 (888L) (47L, 50L)
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 (555L) (28L, 36L)
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 (400L) (18L, 30L)
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 (978L) (48L, 57L)
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 (505L) (28L, 31L)
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 (506L) (28L, 31L)
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 (401L) (18L, 30L)
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 (979L) (48L, 58L)
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 (504L) (28L, 30L)
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 (96L) (8L, 9L)
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 (556L) (28L, 36L)
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 (887L) (46L, 50L)
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 (507L) (28L, 31L)
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 (889L) (47L, 50L)
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 (508L) (28L, 31L)
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 (554L) (28L, 35L)
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 (977L) (48L, 57L)
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 (402L) (18L, 30L)
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 (399L) (18L, 30L)
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 (553L) (28L, 35L)
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 (95L) (8L, 9L)
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 (890L) (47L, 50L)
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 (398L) (18L, 30L)
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 (509L) (28L, 31L)
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 (886L) (46L, 50L)
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 (99L) (8L, 10L)
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 (510L) (28L, 31L)
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 (511L) (28L, 31L)
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 (891L) (47L, 50L)
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 (94L) (8L, 9L)
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 (552L) (28L, 35L)
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 (551L) (28L, 35L)
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 (550L) (28L, 35L)
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 (397L) (18L, 30L)
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 (885L) (46L, 50L)
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 (980L) (48L, 58L)
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 (396L) (18L, 30L)
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 (884L) (46L, 50L)
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 (100L) (8L, 10L)
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 (512L) (28L, 31L)
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 (994L) (48L, 59L)
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 (995L) (48L, 59L)
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 (57L) (6L, 8L)
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 (395L) (18L, 30L)
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 (892L) (47L, 50L)
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 (557L) (28L, 36L)
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 (982L) (48L, 58L)
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 (993L) (48L, 59L)
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 (80L) (7L, 9L)
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 (883L) (46L, 50L)
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 (981L) (48L, 58L)
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 (983L) (48L, 58L)
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 (58L) (6L, 8L)
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 (984L) (48L, 58L)
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 (403L) (18L, 30L)
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 (404L) (19L, 30L)
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 (5L) (2L, 3L)
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 (976L) (48L, 57L)
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 (974L) (48L, 57L)
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 (405L) (19L, 30L)
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 (985L) (48L, 58L)
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 (4L) (2L, 2L)
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 (973L) (48L, 57L)
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 (975L) (48L, 57L)
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 (893L) (47L, 50L)
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 (39L) (5L, 7L)
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 (494L) (28L, 30L)
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 (986L) (48L, 58L)
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 (101L) (8L, 11L)
    printfn "ok 171 HEP_OK_TOKEN"
    ()

[<EntryPoint>]
let main _ =
    chunk0000 ()
    chunk0001 ()
    chunk0002 ()
    chunk0003 ()
    printfn "OK"
    0
