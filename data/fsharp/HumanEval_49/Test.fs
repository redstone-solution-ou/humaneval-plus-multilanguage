module Test

open System
open Solution

let check (c: int) (n: int64) (p: int64) (expected: int64) : unit =
    let result = modp n p
    if result <> expected then
        failwithf "case %d: modp %d %d returned %d, expected %d" c n p result expected

let chunk0000 () =
    check 0 (3L) (5L) (3L)
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 (1101L) (101L) (2L)
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 (0L) (101L) (1L)
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 (3L) (11L) (8L)
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 (100L) (101L) (1L)
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 (30L) (5L) (4L)
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 (31L) (5L) (3L)
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 (5L) (17L) (15L)
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 (10L) (23L) (12L)
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 (20L) (37L) (33L)
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 (50L) (79L) (73L)
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 (100L) (89L) (2L)
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 (200L) (113L) (16L)
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 (7L) (3L) (2L)
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 (12L) (7L) (1L)
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 (50L) (23L) (18L)
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 (101L) (103L) (52L)
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 (20L) (20L) (16L)
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 (37L) (37L) (2L)
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 (200L) (112L) (32L)
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 (19L) (19L) (2L)
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 (3L) (3L) (2L)
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 (200L) (200L) (176L)
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 (79L) (79L) (2L)
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 (17L) (20L) (12L)
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 (100L) (20L) (16L)
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 (100L) (3L) (1L)
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 (6L) (6L) (4L)
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 (23L) (200L) (8L)
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 (78L) (79L) (1L)
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 (6L) (78L) (64L)
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 (5L) (5L) (2L)
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 (6L) (19L) (7L)
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 (5L) (6L) (2L)
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 (7L) (78L) (50L)
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 (113L) (112L) (32L)
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 (3L) (20L) (8L)
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 (6L) (20L) (4L)
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 (7L) (101L) (27L)
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 (101L) (101L) (2L)
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 (7L) (6L) (2L)
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 (5L) (200L) (32L)
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 (17L) (21L) (11L)
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 (21L) (5L) (2L)
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 (10L) (10L) (4L)
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 (20L) (21L) (4L)
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 (20L) (17L) (16L)
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 (17L) (100L) (72L)
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 (19L) (2L) (0L)
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 (99L) (20L) (8L)
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 (17L) (17L) (2L)
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 (7L) (7L) (2L)
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 (79L) (3L) (2L)
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 (6L) (10L) (4L)
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 (99L) (98L) (36L)
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 (78L) (100L) (44L)
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 (79L) (112L) (16L)
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 (112L) (101L) (56L)
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 (112L) (20L) (16L)
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 (19L) (6L) (2L)
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 (8L) (78L) (22L)
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 (79L) (200L) (88L)
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 (112L) (113L) (1L)
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 (10L) (88L) (56L)
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 (112L) (112L) (16L)
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 (12L) (101L) (56L)
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 (8L) (200L) (56L)
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 (80L) (50L) (26L)
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 (113L) (113L) (2L)
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 (20L) (19L) (4L)
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 (50L) (20L) (4L)
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 (12L) (4L) (0L)
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 (202L) (200L) (104L)
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 (19L) (200L) (88L)
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 (98L) (4L) (0L)
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 (19L) (50L) (38L)
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 (113L) (100L) (92L)
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 (8L) (100L) (56L)
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 (200L) (8L) (0L)
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 (17L) (78L) (32L)
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 (37L) (80L) (32L)
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 (88L) (21L) (16L)
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 (202L) (202L) (4L)
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 (10L) (17L) (4L)
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 (19L) (5L) (3L)
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 (19L) (4L) (0L)
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 (36L) (200L) (136L)
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 (101L) (200L) (152L)
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 (112L) (114L) (16L)
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 (88L) (97L) (36L)
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 (17L) (5L) (2L)
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 (200L) (37L) (33L)
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 (100L) (18L) (16L)
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 (88L) (20L) (16L)
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 (20L) (103L) (36L)
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 (6L) (21L) (1L)
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 (7L) (20L) (8L)
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 (19L) (18L) (2L)
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 (21L) (103L) (72L)
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 (80L) (37L) (34L)
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 (21L) (102L) (32L)
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 (36L) (7L) (1L)
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 (100L) (100L) (76L)
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 (20L) (99L) (67L)
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 (36L) (101L) (78L)
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 (80L) (5L) (1L)
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 (36L) (78L) (40L)
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 (234L) (101L) (70L)
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 (50L) (17L) (4L)
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 (4321L) (1009L) (861L)
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 (100000L) (7L) (2L)
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 (9876L) (54321L) (31228L)
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 (1000000L) (999983L) (262144L)
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 (999999L) (100019L) (54811L)
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 (172870L) (530123L) (32374L)
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 (1048576L) (523L) (308L)
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 (523L) (1048576L) (0L)
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 (233L) (101L) (35L)
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 (172870L) (9876L) (2008L)
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 (9875L) (54321L) (15614L)
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 (172871L) (523L) (283L)
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 (1009L) (17L) (2L)
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 (172871L) (172871L) (2L)
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 (999983L) (999983L) (2L)
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 (233L) (233L) (2L)
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 (101L) (54321L) (29066L)
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 (999984L) (999984L) (903088L)
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 (1000002L) (1000000L) (437504L)
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 (50L) (9875L) (7499L)
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 (172870L) (101L) (6L)
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 (232L) (101L) (68L)
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 (523L) (523L) (2L)
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 (172871L) (172870L) (123188L)
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 (7L) (999999L) (128L)
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 (4321L) (4321L) (3499L)
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 (54321L) (17L) (2L)
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 (172872L) (172871L) (4L)
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 (54321L) (54321L) (33053L)
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 (233L) (530123L) (447752L)
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 (4321L) (999999L) (2L)
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 (235L) (234L) (128L)
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 (1000002L) (1000001L) (421982L)
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 (233L) (234L) (32L)
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 (172870L) (172871L) (1L)
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 (17L) (1009L) (911L)
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 (1000003L) (1000003L) (2L)
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 (1000003L) (17L) (8L)
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 (999999L) (172871L) (94084L)
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 (172870L) (172870L) (61594L)
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 (999984L) (172871L) (110263L)
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 (523L) (100000L) (28608L)
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 (100019L) (172872L) (145184L)
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 (9877L) (54321L) (8135L)
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 (16L) (16L) (0L)
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 (7L) (233L) (128L)
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 (18L) (235L) (119L)
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 (1000002L) (1000002L) (64L)
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 (101L) (530123L) (163011L)
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 (999984L) (101L) (31L)
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 (172871L) (235L) (8L)
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 (101L) (50L) (2L)
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 (1000002L) (18L) (10L)
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 (999984L) (999983L) (4L)
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 (172869L) (172869L) (21761L)
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 (524L) (523L) (4L)
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 (233L) (172871L) (12294L)
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 (1000000L) (172871L) (15297L)
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 (999984L) (235L) (61L)
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 (999999L) (999999L) (399680L)
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 (101L) (1000000L) (410752L)
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 (232L) (232L) (24L)
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 (172871L) (172869L) (87044L)
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 (9877L) (9877L) (4622L)
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 (1000000L) (524L) (84L)
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 (1000001L) (7L) (4L)
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 (1048576L) (524L) (172L)
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 (51L) (50L) (48L)
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 (530123L) (530123L) (146627L)
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 (9877L) (9875L) (7897L)
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 (522L) (524L) (4L)
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 (7L) (9877L) (128L)
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 (9876L) (9876L) (4096L)
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 (999984L) (999999L) (822277L)
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 (530123L) (9877L) (6332L)
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 (999984L) (999985L) (469736L)
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 (1000003L) (523L) (432L)
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 (172869L) (172871L) (86436L)
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 (999984L) (999998L) (635826L)
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 (4321L) (233L) (1L)
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 (9877L) (9876L) (8192L)
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 (999999L) (18L) (8L)
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 (1000000L) (1000000L) (109376L)
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 (172871L) (530123L) (64748L)
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 (9874L) (9875L) (7159L)
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 (523L) (99999L) (95825L)
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 (1000003L) (54321L) (25463L)
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 (9L) (1000001L) (512L)
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 (172872L) (1009L) (1L)
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 (54323L) (523L) (260L)
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 (235L) (1009L) (278L)
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 (522L) (999983L) (842301L)
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 (233L) (9877L) (2314L)
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 (1000000L) (999999L) (799360L)
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 (9875L) (530123L) (444663L)
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 (9877L) (54322L) (51398L)
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 (231L) (231L) (134L)
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 (18L) (9875L) (5394L)
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 (172869L) (18L) (8L)
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 (1000000L) (172870L) (143246L)
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 (522L) (100000L) (14304L)
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 (524L) (1009L) (225L)
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 (530124L) (530123L) (293254L)
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 (234L) (16L) (0L)
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 (102L) (1000000L) (821504L)
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 (51L) (1009L) (205L)
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 (18L) (172869L) (89275L)
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 (51L) (51L) (8L)
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 (9875L) (172871L) (67654L)
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 (1000003L) (1000002L) (128L)
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 (523L) (524L) (8L)
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 (17L) (172872L) (131072L)
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 (523L) (1048577L) (8L)
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 (522L) (17L) (4L)
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 (99999L) (99999L) (86777L)
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 (530122L) (231L) (37L)
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 (234L) (999984L) (686224L)
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 (8L) (9877L) (256L)
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 (999983L) (999984L) (951536L)
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 (9L) (101L) (7L)
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 (7L) (999984L) (128L)
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 (232L) (530122L) (170680L)
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 (523L) (172869L) (119651L)
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 (999999L) (19L) (18L)
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 (9875L) (99999L) (31784L)
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 (54320L) (54321L) (43687L)
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 (233L) (999985L) (286997L)
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 (522L) (9876L) (2680L)
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 (4322L) (172869L) (148402L)
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 (16L) (9875L) (6286L)
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 (17L) (9877L) (2671L)
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 (522L) (9877L) (1534L)
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 (232L) (999984L) (421552L)
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 (172870L) (9875L) (9674L)
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 (9875L) (9875L) (4443L)
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 (54322L) (7L) (2L)
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 (172870L) (172869L) (43522L)
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 (4320L) (1009L) (935L)
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 (1000001L) (524L) (168L)
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 (530122L) (19L) (16L)
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 (54322L) (4321L) (2150L)
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 (19L) (17L) (8L)
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 (54323L) (530124L) (470600L)
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 (233L) (9878L) (5002L)
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 (54323L) (232L) (8L)
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 (172869L) (4322L) (1960L)
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 (4320L) (999984L) (337744L)
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 (9878L) (9875L) (5919L)
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 (52L) (51L) (16L)
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 (1000001L) (1000000L) (218752L)
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 (1048577L) (1000001L) (600001L)
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 (54322L) (1000000L) (106304L)
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 (530122L) (530123L) (338375L)
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 (8L) (530122L) (256L)
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 (7L) (1000001L) (128L)
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 (100019L) (172871L) (144745L)
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 (9876L) (523L) (444L)
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 (1048576L) (1009L) (993L)
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 (4322L) (530123L) (229673L)
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 (6L) (100000L) (64L)
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 (172871L) (18L) (14L)
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 (232L) (522L) (430L)
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 (1000000L) (18L) (16L)
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 (9877L) (9878L) (9302L)
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 (524L) (51L) (16L)
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 (1009L) (233L) (142L)
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 (172872L) (1010L) (226L)
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 (6L) (530123L) (64L)
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 (1009L) (234L) (2L)
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 (523L) (172870L) (828L)
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 (18L) (524L) (144L)
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 (530123L) (1009L) (692L)
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 (100019L) (100019L) (2L)
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 (9875L) (524L) (348L)
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 (1048576L) (4322L) (44L)
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 (9874L) (999983L) (711984L)
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 (530124L) (9875L) (3091L)
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 (54320L) (101L) (95L)
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 (172870L) (1048577L) (1047553L)
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 (1048577L) (54322L) (52340L)
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 (1000001L) (999984L) (444272L)
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 (19L) (9L) (2L)
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 (233L) (100L) (92L)
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 (1000001L) (1000001L) (210991L)
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 (9878L) (9877L) (9244L)
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 (234L) (235L) (204L)
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 (1048576L) (100019L) (32370L)
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 (19L) (1000001L) (524288L)
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 (9874L) (9874L) (4L)
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 (19L) (10L) (8L)
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 (54320L) (1010L) (196L)
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 (1000000L) (9877L) (443L)
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 (234L) (1000001L) (295394L)
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 (1000000L) (999984L) (722128L)
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 (232L) (172872L) (105352L)
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 (1000000L) (4320L) (3616L)
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 (19L) (524L) (288L)
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 (172871L) (1009L) (505L)
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 (1000002L) (1000003L) (1L)
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 (235L) (100000L) (94368L)
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 (4320L) (4320L) (1216L)
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 (8L) (232L) (24L)
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 (523L) (999985L) (857523L)
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 (100019L) (530122L) (323788L)
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 (19L) (235L) (3L)
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 (1009L) (1009L) (2L)
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 (101L) (1009L) (328L)
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 (54321L) (100L) (52L)
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 (236L) (236L) (16L)
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 (1000001L) (530123L) (350858L)
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 (172871L) (6L) (2L)
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 (4322L) (1010L) (784L)
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 (172872L) (172872L) (151264L)
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 (9876L) (18L) (10L)
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 (235L) (236L) (8L)
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 (50L) (523L) (10L)
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 (9876L) (999983L) (847970L)
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 (172873L) (172872L) (129656L)
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 (234L) (233L) (4L)
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 (19L) (100L) (88L)
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 (18L) (18L) (10L)
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 (172870L) (172868L) (52564L)
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 (172873L) (1009L) (2L)
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 (1048577L) (4322L) (88L)
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 (19L) (9875L) (913L)
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 (522L) (522L) (100L)
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 (999983L) (530123L) (72289L)
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 (530123L) (524L) (504L)
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 (999998L) (999999L) (199840L)
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 (523L) (17L) (8L)
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 (18L) (1000001L) (262144L)
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 (172868L) (235L) (1L)
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 (1000002L) (530122L) (284714L)
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 (172869L) (232L) (40L)
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 (4320L) (233L) (117L)
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 (7L) (999983L) (128L)
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 (172869L) (9875L) (4837L)
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 (18L) (523L) (121L)
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 (101L) (999999L) (598721L)
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 (8L) (54321L) (256L)
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 (9875L) (1048577L) (1015809L)
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 (172869L) (172870L) (117232L)
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 (9877L) (233L) (126L)
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 (10L) (999983L) (1024L)
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 (525L) (9877L) (2395L)
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 (9878L) (9874L) (64L)
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 (99999L) (9877L) (995L)
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 (4321L) (999985L) (870032L)
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 (52L) (172872L) (57472L)
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 (17L) (172873L) (131072L)
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 (999984L) (530122L) (60602L)
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 (1009L) (4320L) (2432L)
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 (999985L) (999983L) (8L)
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 (530122L) (100019L) (63375L)
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 (999998L) (18L) (4L)
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 (172872L) (530122L) (399484L)
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 (522L) (9875L) (7804L)
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 (1000000L) (54322L) (45474L)
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 (172871L) (172872L) (75632L)
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 (1009L) (235L) (147L)
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 (99999L) (523L) (3L)
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 (99999L) (1048576L) (0L)
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 (19L) (4322L) (1326L)
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 (1000000L) (525L) (226L)
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 (4319L) (4320L) (608L)
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 (525L) (17L) (15L)
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 (530124L) (999997L) (579114L)
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 (522L) (54322L) (19786L)
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 (54323L) (9877L) (3714L)
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 (522L) (530124L) (295660L)
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 (9875L) (530124L) (484964L)
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 (523L) (18L) (2L)
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 (172868L) (172868L) (142792L)
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 (54323L) (231L) (74L)
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 (100000L) (100000L) (9376L)
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 (999984L) (7L) (1L)
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 (172873L) (19L) (2L)
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 (9876L) (9877L) (2311L)
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 (172871L) (999983L) (589981L)
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 (18L) (19L) (1L)
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 (233L) (236L) (120L)
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 (4320L) (50L) (26L)
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 (234L) (9878L) (126L)
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 (999985L) (172871L) (47655L)
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 (1048576L) (1048576L) (0L)
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 (102L) (54322L) (23040L)
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 (999997L) (100019L) (88717L)
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 (4318L) (4320L) (2464L)
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 (238L) (236L) (64L)
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 (101L) (52L) (32L)
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 (4322L) (1009L) (713L)
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 (999997L) (18L) (2L)
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 (999985L) (8L) (0L)
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 (1048577L) (49L) (32L)
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 (19L) (102L) (8L)
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 (4323L) (999985L) (480173L)
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 (1011L) (1010L) (28L)
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 (999984L) (18L) (10L)
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 (1048576L) (1048575L) (65536L)
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 (231L) (530122L) (85340L)
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 (172868L) (172869L) (97315L)
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 (4323L) (4320L) (1088L)
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 (8L) (999999L) (256L)
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 (999998L) (999998L) (394018L)
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 (9877L) (4320L) (3872L)
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 (54322L) (54322L) (17956L)
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 (525L) (525L) (407L)
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 (525L) (524L) (32L)
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 (100019L) (232L) (8L)
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 (102L) (9876L) (7708L)
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 (233L) (102L) (2L)
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 (9877L) (999998L) (598552L)
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 (4321L) (1000001L) (193504L)
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 (9877L) (999983L) (695957L)
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 (522L) (100001L) (39934L)
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 (525L) (54323L) (14199L)
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 (16L) (20L) (16L)
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 (10L) (236L) (80L)
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 (4318L) (19L) (5L)
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 (7L) (232L) (128L)
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 (999984L) (232L) (168L)
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 (9875L) (9877L) (6094L)
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 (100000L) (236L) (20L)
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 (100018L) (100019L) (1L)
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 (1000002L) (54322L) (18930L)
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 (172869L) (172868L) (112716L)
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 (100018L) (172873L) (151950L)
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 (999985L) (52L) (28L)
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 (99L) (54321L) (34427L)
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 (9878L) (17L) (13L)
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 (20L) (18L) (4L)
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 (233L) (172872L) (37832L)
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 (1048577L) (1048577L) (131072L)
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 (236L) (102L) (16L)
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 (16L) (6L) (4L)
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 (1000002L) (999984L) (888544L)
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 (1000002L) (100000L) (37504L)
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 (999983L) (172870L) (136558L)
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 (9878L) (9878L) (8726L)
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 (232L) (17L) (1L)
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 (1011L) (1009L) (8L)
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 (234L) (530124L) (6028L)
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 (238L) (99L) (25L)
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 (530122L) (530122L) (193438L)
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 (100000L) (172871L) (3224L)
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 (999997L) (16L) (0L)
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 (999985L) (172872L) (137720L)
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 (100018L) (100018L) (6970L)
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 (530124L) (530124L) (440812L)
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 (9L) (4322L) (512L)
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 (999997L) (17L) (15L)
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 (231L) (523L) (370L)
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 (16L) (999997L) (65536L)
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 (9875L) (52L) (20L)
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 (1011L) (9878L) (2686L)
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 (172870L) (100000L) (15424L)
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 (102L) (4321L) (709L)
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 (100019L) (530123L) (206135L)
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 (999983L) (9875L) (783L)
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 (530123L) (521L) (476L)
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 (18L) (20L) (4L)
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 (1008L) (1009L) (1L)
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 (1000002L) (525L) (379L)
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 (530123L) (530124L) (485468L)
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 (172870L) (9878L) (4170L)
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 (100000L) (6L) (4L)
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 (524L) (524L) (16L)
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 (52L) (1000001L) (775373L)
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 (172873L) (236L) (220L)
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 (10L) (234L) (88L)
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 (236L) (172874L) (17000L)
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 (10L) (1000001L) (1024L)
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 (9875L) (9876L) (2048L)
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 (1009L) (18L) (2L)
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 (19L) (1048577L) (524288L)
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 (999984L) (1009L) (404L)
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 (9875L) (9874L) (8L)
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 (18L) (231L) (190L)
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 (172873L) (1048576L) (0L)
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 (999983L) (172871L) (141567L)
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 (4322L) (1048576L) (0L)
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 (99999L) (9878L) (5176L)
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 (233L) (232L) (48L)
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 (4322L) (172870L) (164844L)
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 (19L) (1000002L) (524288L)
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 (54319L) (54320L) (51088L)
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 (7L) (8L) (0L)
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 (999985L) (999986L) (554894L)
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 (100000L) (9L) (7L)
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 (50L) (50L) (24L)
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 (530121L) (530122L) (361780L)
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 (1010L) (100018L) (93142L)
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 (238L) (238L) (30L)
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 (999984L) (100001L) (94583L)
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 (172871L) (1010L) (618L)
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 (100000L) (524L) (324L)
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 (1008L) (18L) (10L)
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 (524L) (18L) (4L)
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 (9L) (530122L) (512L)
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 (16L) (82L) (18L)
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 (1009L) (16L) (0L)
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 (52L) (522L) (484L)
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 (100001L) (172871L) (6448L)
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 (54323L) (530123L) (217500L)
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 (172873L) (172873L) (131072L)
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 (100018L) (233L) (204L)
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 (530122L) (7L) (2L)
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 (4321L) (4319L) (1129L)
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 (52L) (17L) (16L)
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 (1000001L) (999998L) (152150L)
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 (100001L) (100001L) (2048L)
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 (231L) (1000003L) (244291L)
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 (100L) (1011L) (832L)
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 (100000L) (999985L) (942811L)
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 (524L) (999999L) (321304L)
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 (54321L) (172871L) (70372L)
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 (18L) (999984L) (262144L)
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 (9L) (9L) (8L)
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 (54322L) (172873L) (125549L)
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 (172869L) (100001L) (37802L)
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 (235L) (9878L) (252L)
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 (237L) (236L) (32L)
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 (999986L) (9875L) (6264L)
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 (77L) (1010L) (162L)
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 (172871L) (999999L) (227273L)
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 (232L) (4322L) (2808L)
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 (17L) (4320L) (1472L)
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 (18L) (1009L) (813L)
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 (172873L) (172874L) (51014L)
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 (172871L) (524L) (224L)
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 (100001L) (1048576L) (0L)
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 (100L) (16L) (0L)
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 (19L) (999986L) (524288L)
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 (525L) (523L) (8L)
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 (54318L) (172873L) (126697L)
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 (1000003L) (530122L) (39306L)
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 (1009L) (9L) (2L)
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 (77L) (172871L) (120876L)
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 (1008L) (234L) (118L)
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 (9L) (521L) (512L)
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 (9874L) (530124L) (507544L)
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 (52L) (1000002L) (189256L)
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 (9875L) (54319L) (19299L)
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 (234L) (54320L) (7904L)
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 (54323L) (522L) (356L)
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 (100L) (999984L) (493216L)
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 (9877L) (530124L) (349484L)
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 (100L) (999997L) (646266L)
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 (231L) (8L) (0L)
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 (524L) (17L) (16L)
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 (54320L) (54322L) (31650L)
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 (4320L) (523L) (81L)
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 (1000000L) (999986L) (21154L)
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 (51L) (1011L) (512L)
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 (4322L) (100019L) (30896L)
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 (18L) (9874L) (5420L)
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 (522L) (521L) (4L)
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 (1000002L) (4323L) (598L)
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 (54323L) (54322L) (35912L)
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 (52L) (52L) (16L)
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 (172870L) (1000004L) (8576L)
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 (16L) (1009L) (960L)
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 (82L) (82L) (4L)
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 (999998L) (524L) (152L)
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 (9874L) (54321L) (7807L)
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 (231L) (54322L) (35580L)
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 (4318L) (54321L) (38119L)
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 (100018L) (999986L) (82976L)
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 (4322L) (232L) (96L)
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 (1000002L) (172872L) (114472L)
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 (4322L) (4322L) (4L)
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 (999986L) (1048576L) (0L)
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 (54318L) (231L) (190L)
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 (234L) (524L) (220L)
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 (54318L) (4319L) (491L)
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 (8L) (8L) (0L)
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 (530122L) (9877L) (3166L)
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 (521L) (233L) (117L)
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 (172869L) (54321L) (11051L)
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 (1000004L) (1000001L) (687927L)
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 (999983L) (530122L) (295362L)
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 (54322L) (54319L) (16L)
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 (8L) (172869L) (256L)
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 (530121L) (530121L) (287684L)
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 (51L) (54319L) (8727L)
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 (1011L) (1048576L) (0L)
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 (4319L) (9875L) (8163L)
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 (172870L) (4323L) (1684L)
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 (17L) (530124L) (131072L)
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 (1048576L) (1048577L) (65536L)
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 (1048578L) (1048577L) (262144L)
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 (172872L) (18L) (10L)
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 (172873L) (999997L) (847027L)
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 (100001L) (4322L) (1676L)
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 (100018L) (1008L) (16L)
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 (0L) (1L) (0L)
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 (1L) (1L) (0L)
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 (0L) (2L) (1L)
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 (1L) (2L) (0L)
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 (2L) (2L) (0L)
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 (99L) (2L) (0L)
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 (100L) (2L) (0L)
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 (2L) (1L) (0L)
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 (0L) (100L) (1L)
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 (50L) (1000000L) (842624L)
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 (99999L) (100000L) (54688L)
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 (234L) (523L) (345L)
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 (999999L) (1048576L) (0L)
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 (530123L) (234L) (176L)
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 (99997L) (100000L) (88672L)
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 (99997L) (9877L) (2718L)
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 (99997L) (9878L) (1294L)
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 (99997L) (99997L) (82968L)
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 (999999L) (999983L) (131072L)
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 (1048577L) (172870L) (70352L)
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 (99999L) (100019L) (17558L)
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 (234L) (100L) (84L)
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 (101L) (523L) (200L)
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 (99998L) (99997L) (65939L)
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 (7L) (100L) (28L)
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 (17L) (234L) (32L)
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 (54321L) (172870L) (147012L)
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 (999983L) (99997L) (73621L)
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 (17L) (999984L) (131072L)
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 (9876L) (54322L) (52860L)
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 (530124L) (234L) (118L)
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 (50L) (100019L) (97608L)
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 (99997L) (523L) (393L)
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 (17L) (99997L) (31075L)
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 (99999L) (100020L) (84728L)
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 (999982L) (999982L) (11412L)
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 (100L) (7L) (2L)
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 (100000L) (9876L) (1696L)
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 (54322L) (100L) (4L)
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 (16L) (999984L) (65536L)
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 (1000000L) (1000001L) (605496L)
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 (99L) (7L) (1L)
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 (999998L) (100019L) (77415L)
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 (530124L) (235L) (6L)
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 (234L) (234L) (64L)
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 (9878L) (1048576L) (0L)
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 (530124L) (9878L) (7276L)
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 (7L) (234L) (128L)
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 (98L) (99L) (58L)
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 (530123L) (54321L) (22604L)
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 (100L) (99L) (34L)
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 (1000000L) (234L) (16L)
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 (16L) (523L) (161L)
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 (4321L) (99997L) (60213L)
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 (1048576L) (530123L) (3903L)
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 (999985L) (999984L) (806192L)
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 (172870L) (999998L) (425228L)
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 (101L) (530122L) (166814L)
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 (999982L) (524L) (208L)
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 (999983L) (524L) (416L)
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 (99L) (101L) (51L)
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 (999998L) (9878L) (2896L)
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 (530123L) (235L) (3L)
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 (1048576L) (999982L) (374496L)
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 (530123L) (99997L) (61421L)
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 (8L) (7L) (4L)
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 (54322L) (530125L) (496429L)
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 (999982L) (4321L) (2768L)
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 (76L) (100000L) (19136L)
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 (7L) (523L) (128L)
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 (99999L) (16L) (0L)
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 (54322L) (234L) (88L)
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 (999982L) (999983L) (1L)
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 (101L) (100L) (52L)
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 (530122L) (524L) (252L)
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 (1048575L) (46L) (24L)
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 (99999L) (15L) (8L)
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 (999998L) (76L) (28L)
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 (99L) (100L) (88L)
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 (9876L) (1010L) (586L)
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 (99998L) (100000L) (77344L)
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 (101L) (99998L) (56946L)
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 (999981L) (4321L) (1384L)
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 (1000000L) (233L) (71L)
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 (9877L) (1048576L) (0L)
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 (100020L) (9878L) (3576L)
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 (17L) (1000000L) (131072L)
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 (523L) (522L) (200L)
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 (100L) (9876L) (4396L)
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 (54322L) (99997L) (68367L)
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 (999981L) (1048577L) (1048575L)
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 (54322L) (54321L) (11785L)
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 (100000L) (233L) (23L)
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 (4321L) (999983L) (879703L)
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 (1048575L) (99L) (98L)
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 (98L) (101L) (76L)
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 (530123L) (99996L) (2048L)
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 (98L) (98L) (18L)
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 (999981L) (4320L) (512L)
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 (523L) (99997L) (44823L)
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 (1048579L) (1048577L) (524288L)
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 (99996L) (99997L) (41484L)
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 (522L) (523L) (1L)
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 (15L) (54321L) (32768L)
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 (98L) (1048577L) (262144L)
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 (17L) (999999L) (131072L)
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 (522L) (1000000L) (114304L)
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 (54321L) (1000000L) (553152L)
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 (999999L) (100020L) (80408L)
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 (99L) (999981L) (27431L)
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 (233L) (54322L) (33676L)
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 (530124L) (99997L) (22845L)
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 (9876L) (522L) (226L)
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 (999998L) (530122L) (514784L)
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 (100019L) (4321L) (2473L)
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 (99996L) (9877L) (1359L)
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 (999985L) (999985L) (939472L)
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 (100020L) (54322L) (42900L)
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 (16L) (9878L) (6268L)
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 (1048576L) (234L) (16L)
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 (235L) (999998L) (34814L)
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 (530123L) (100L) (8L)
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 (234L) (999999L) (898507L)
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 (9876L) (1048577L) (983041L)
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 (235L) (46L) (16L)
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 (15L) (9878L) (3134L)
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 (15L) (523L) (342L)
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 (999999L) (100018L) (56028L)
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 (523L) (99L) (74L)
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 (100020L) (99L) (1L)
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 (97L) (172870L) (156742L)
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 (235L) (999999L) (797015L)
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 (101L) (234L) (32L)
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 (8L) (99L) (58L)
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 (1048575L) (1048575L) (32768L)
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 (530122L) (99996L) (1024L)
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 (999999L) (4321L) (3173L)
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 (100L) (999981L) (54862L)
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 (76L) (76L) (16L)
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 (99997L) (98L) (72L)
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 (1048576L) (9876L) (3376L)
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 (521L) (1000000L) (57152L)
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 (999999L) (234L) (8L)
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 (530124L) (530125L) (334716L)
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 (54321L) (4320L) (3392L)
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 (1048574L) (172870L) (8794L)
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 (1048578L) (1048576L) (0L)
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 (530124L) (1048575L) (16L)
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 (1048576L) (7L) (2L)
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 (1048576L) (9877L) (1990L)
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 (9879L) (9878L) (7574L)
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 (99998L) (530122L) (371226L)
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 (9876L) (524L) (172L)
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 (524L) (172870L) (1656L)
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 (4320L) (99997L) (80105L)
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 (233L) (1000000L) (598592L)
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 (16L) (1048576L) (65536L)
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 (54322L) (1048576L) (0L)
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 (98L) (97L) (4L)
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 (9878L) (530123L) (376566L)
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 (523L) (54321L) (53753L)
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 (7L) (172870L) (128L)
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 (99998L) (1048576L) (0L)
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 (4320L) (99999L) (1L)
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 (1011L) (99997L) (46121L)
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 (46L) (235L) (189L)
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 (999983L) (99999L) (90167L)
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 (999998L) (172870L) (165464L)
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 (1000000L) (999982L) (641166L)
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 (100020L) (50L) (26L)
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 (100020L) (1048576L) (0L)
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 (101L) (99997L) (42062L)
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 (530125L) (999982L) (571348L)
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 (1048575L) (100001L) (88395L)
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 (4321L) (1011L) (158L)
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 (9878L) (521L) (391L)
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 (1011L) (1011L) (8L)
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 (54322L) (99998L) (73806L)
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 (1010L) (1010L) (14L)
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 (1048576L) (522L) (16L)
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 (530122L) (99995L) (88874L)
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 (1000000L) (100020L) (60796L)
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 (97L) (98L) (58L)
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 (172871L) (9878L) (8340L)
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 (101L) (9878L) (7086L)
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 (9876L) (1048575L) (65536L)
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 (9876L) (530125L) (357261L)
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 (54321L) (100001L) (19637L)
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 (999999L) (530122L) (499446L)
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 (234L) (999998L) (517406L)
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 (99997L) (530125L) (63172L)
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 (235L) (99997L) (71157L)
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 (234L) (530125L) (308309L)
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 (15L) (101L) (44L)
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 (530122L) (522L) (196L)
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 (1000001L) (172872L) (143672L)
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 (54322L) (999984L) (85936L)
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 (530125L) (54321L) (36095L)
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 (530122L) (100L) (4L)
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 (88L) (88L) (80L)
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 (99999L) (999983L) (302459L)
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 (1048577L) (9878L) (8730L)
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 (530124L) (99999L) (81073L)
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 (16L) (1048577L) (65536L)
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 (172870L) (100019L) (28531L)
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 (1048576L) (99995L) (65536L)
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 (1000001L) (234L) (32L)
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 (17L) (999985L) (131072L)
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 (99999L) (4321L) (2454L)
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 (233L) (99996L) (20000L)
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 (1048577L) (9877L) (3980L)
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 (100021L) (100021L) (6470L)
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 (97L) (9878L) (7234L)
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 (100021L) (54322L) (31478L)
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 (100021L) (99996L) (30968L)
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 (7L) (54321L) (128L)
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 (530122L) (9878L) (6758L)
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 (521L) (17L) (2L)
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 (100019L) (1048578L) (8L)
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 (1048574L) (1048574L) (4L)
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 (235L) (1000000L) (394368L)
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 (521L) (521L) (2L)
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 (1010L) (8L) (0L)
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 (530122L) (172871L) (41529L)
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 (1000000L) (15L) (1L)
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 (1048581L) (1048580L) (512L)
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 (235L) (8L) (0L)
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 (97L) (76L) (52L)
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 (99998L) (172872L) (66784L)
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 (4319L) (99999L) (50000L)
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 (9878L) (54321L) (16270L)
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 (46L) (1048575L) (64L)
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 (98L) (999981L) (513706L)
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 (98L) (100018L) (43990L)
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 (99996L) (100000L) (94336L)
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 (235L) (521L) (10L)
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 (100020L) (100020L) (64276L)
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 (17L) (1048578L) (131072L)
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 (99998L) (99998L) (4L)
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 (530124L) (100000L) (13216L)
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 (523L) (1048575L) (8L)
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 (522L) (999985L) (928754L)
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 (14L) (15L) (4L)
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 (999986L) (999983L) (16L)
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 (99997L) (97L) (44L)
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 (233L) (523L) (434L)
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 (999985L) (1048574L) (32768L)
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 (99995L) (99998L) (25000L)
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 (100000L) (100001L) (1024L)
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 (1048578L) (1048578L) (64L)
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 (99999L) (1048578L) (1048574L)
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 (1048574L) (100020L) (42064L)
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 (99997L) (1048576L) (0L)
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 (1048576L) (100001L) (76789L)
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 (4321L) (99999L) (2L)
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 (99996L) (99996L) (40L)
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 (17L) (99998L) (31074L)
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 (234L) (530123L) (365381L)
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 (530122L) (1048576L) (0L)
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 (1048577L) (1048576L) (0L)
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 (97L) (99996L) (8972L)
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 (522L) (54321L) (54037L)
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 (9879L) (1048580L) (32768L)
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 (4320L) (100000L) (76576L)
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 (999983L) (100000L) (81408L)
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 (9876L) (77L) (64L)
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 (101L) (99L) (68L)
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 (98L) (4321L) (3015L)
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 (98L) (9876L) (3568L)
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 (1048574L) (999998L) (32008L)
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 (235L) (99999L) (23420L)
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 (16L) (9879L) (6262L)
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 (99998L) (234L) (4L)
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 (100018L) (100000L) (62144L)
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 (17L) (99999L) (31073L)
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 (15L) (50L) (18L)
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 (99999L) (99998L) (8L)
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 (530122L) (530121L) (45247L)
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 (172872L) (4321L) (2640L)
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 (100019L) (100020L) (82148L)
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 (235L) (235L) (173L)
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 (49L) (50L) (12L)
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 (100000L) (14L) (2L)
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 (99996L) (16L) (0L)
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 (999984L) (100019L) (19558L)
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 (233L) (524L) (372L)
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 (76L) (523L) (144L)
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 (100021L) (530122L) (234908L)
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 (99L) (99997L) (60514L)
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 (100020L) (100021L) (3235L)
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 (1048580L) (99995L) (48626L)
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 (523L) (999983L) (684619L)
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 (54321L) (233L) (16L)
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 (1010L) (101L) (14L)
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 (234L) (232L) (96L)
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 (100018L) (232L) (120L)
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 (100L) (98L) (72L)
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 (100L) (99998L) (78472L)
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 (100020L) (9879L) (9868L)
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 (100020L) (1048577L) (1048576L)
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 (76L) (9878L) (438L)
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 (77L) (9876L) (380L)
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 (76L) (99999L) (93580L)
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 (50L) (49L) (11L)
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 (99996L) (999999L) (49960L)
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 (100020L) (1048578L) (16L)
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 (1048576L) (999983L) (496454L)
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 (99999L) (102L) (26L)
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 (4321L) (530123L) (379898L)
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 (1048577L) (1048578L) (32L)
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 (46L) (530122L) (17144L)
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 (1048574L) (100019L) (58102L)
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 (530125L) (99L) (65L)
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 (999999L) (1000000L) (554688L)
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 (1010L) (999986L) (572628L)
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 (235L) (530123L) (200639L)
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 (999981L) (54322L) (26008L)
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 (9879L) (9880L) (3128L)
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 (88L) (89L) (1L)
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 (1000000L) (54321L) (9973L)
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 (999981L) (999981L) (512L)
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 (4319L) (999982L) (3976L)
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 (76L) (530125L) (397136L)
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 (1048575L) (1048576L) (0L)
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 (47L) (47L) (2L)
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 (101L) (102L) (32L)
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 (1048579L) (100L) (88L)
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 (530122L) (101L) (77L)
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 (100002L) (100001L) (4096L)
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 (9876L) (4319L) (1527L)
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 (1011L) (521L) (196L)
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 (54321L) (54322L) (8978L)
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 (7L) (100017L) (128L)
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 (4320L) (9876L) (1252L)
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 (99999L) (9876L) (848L)
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 (97L) (97L) (2L)
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 (99999L) (1048579L) (481790L)
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 (9880L) (100000L) (14176L)
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 (999985L) (522L) (452L)
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 (54320L) (54320L) (47856L)
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 (234L) (97L) (47L)
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 (76L) (234L) (16L)
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 (89L) (89L) (2L)
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 (7L) (97L) (31L)
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 (99996L) (172870L) (31876L)
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 (9879L) (999999L) (760040L)
    printfn "ok 949 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 950 (1048575L) (999985L) (926108L)
    printfn "ok 950 HEP_OK_TOKEN"
    check 951 (999984L) (99999L) (80335L)
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 (15L) (1000001L) (32768L)
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 (530122L) (100021L) (90415L)
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 (17L) (523L) (322L)
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 (9876L) (999981L) (444943L)
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 (530122L) (523L) (376L)
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 (999985L) (98L) (30L)
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 (98L) (530124L) (384556L)
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 (999986L) (999982L) (182592L)
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 (46L) (46L) (4L)
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 (1048580L) (1048580L) (256L)
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 (16L) (524L) (36L)
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 (101L) (7L) (4L)
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 (530125L) (47L) (12L)
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 (999999L) (999984L) (861056L)
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 (100L) (100018L) (75942L)
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 (1048574L) (88L) (16L)
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 (54320L) (1048578L) (262144L)
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 (1012L) (1011L) (16L)
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 (9878L) (7L) (4L)
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 (14L) (54321L) (16384L)
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 (172871L) (100019L) (57062L)
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 (96L) (172870L) (164806L)
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 (4318L) (1048576L) (0L)
    printfn "ok 974 HEP_OK_TOKEN"
    check 975 (89L) (100000L) (62112L)
    printfn "ok 975 HEP_OK_TOKEN"
    check 976 (530122L) (999983L) (528756L)
    printfn "ok 976 HEP_OK_TOKEN"
    check 977 (1048575L) (99997L) (61739L)
    printfn "ok 977 HEP_OK_TOKEN"
    check 978 (235L) (530125L) (86493L)
    printfn "ok 978 HEP_OK_TOKEN"
    check 979 (8L) (236L) (20L)
    printfn "ok 979 HEP_OK_TOKEN"
    check 980 (999981L) (172870L) (163792L)
    printfn "ok 980 HEP_OK_TOKEN"
    check 981 (89L) (54322L) (18676L)
    printfn "ok 981 HEP_OK_TOKEN"
    check 982 (530125L) (530124L) (351500L)
    printfn "ok 982 HEP_OK_TOKEN"
    check 983 (47L) (89L) (8L)
    printfn "ok 983 HEP_OK_TOKEN"
    check 984 (100002L) (999998L) (346584L)
    printfn "ok 984 HEP_OK_TOKEN"
    check 985 (1048581L) (46L) (18L)
    printfn "ok 985 HEP_OK_TOKEN"
    check 986 (76L) (530123L) (203476L)
    printfn "ok 986 HEP_OK_TOKEN"
    check 987 (1048576L) (521L) (228L)
    printfn "ok 987 HEP_OK_TOKEN"
    check 988 (7L) (9880L) (128L)
    printfn "ok 988 HEP_OK_TOKEN"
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
