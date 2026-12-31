module Test

open System
open Solution

let check (c: int) (number: int64) (need: int64) (remaining: int64) (expected: int64 * int64) : unit =
    let result = eat number need remaining
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected

let chunk0000 () =
    check 0 5L 6L 10L (11L, 4L)
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 4L 8L 9L (12L, 1L)
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 1L 10L 10L (11L, 0L)
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 2L 11L 5L (7L, 0L)
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 4L 5L 7L (9L, 2L)
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 4L 5L 1L (5L, 0L)
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 0L 0L 0L (0L, 0L)
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 10L 0L 10L (10L, 10L)
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 0L 10L 5L (5L, 0L)
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 5L 0L 5L (5L, 5L)
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 2L 2L 2L (4L, 0L)
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 999L 1L 0L (999L, 0L)
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 0L 999L 1L (1L, 0L)
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 500L 500L 1000L (1000L, 500L)
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 1L 10L 5L (6L, 0L)
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 0L 0L 5L (0L, 5L)
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 0L 0L 1L (0L, 1L)
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 999L 5L 5L (1004L, 0L)
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 999L 5L 500L (1004L, 495L)
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 999L 10L 5L (1004L, 0L)
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 5L 6L 6L (11L, 0L)
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 999L 2L 1L (1000L, 0L)
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 5L 5L 5L (10L, 0L)
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 0L 10L 500L (10L, 490L)
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 5L 10L 5L (10L, 0L)
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 1L 0L 1L (1L, 1L)
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 6L 0L 6L (6L, 6L)
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 0L 4L 0L (0L, 0L)
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 10L 999L 4L (14L, 0L)
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 9L 0L 10L (9L, 10L)
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 999L 2L 500L (1001L, 498L)
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 999L 0L 0L (999L, 0L)
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 7L 7L 6L (13L, 0L)
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 9L 1000L 10L (19L, 0L)
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 4L 10L 4L (8L, 0L)
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 999L 1L 999L (1000L, 998L)
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 0L 5L 1L (1L, 0L)
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 3L 9L 4L (7L, 0L)
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 7L 6L 6L (13L, 0L)
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 10L 5L 10L (15L, 5L)
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 5L 10L 10L (15L, 0L)
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 999L 2L 10L (1001L, 8L)
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 999L 0L 999L (999L, 999L)
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 999L 1L 1L (1000L, 0L)
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 1000L 1L 999L (1001L, 998L)
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 6L 10L 5L (11L, 0L)
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 999L 6L 7L (1005L, 1L)
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 6L 0L 10L (6L, 10L)
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 10L 5L 5L (15L, 0L)
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 4L 5L 5L (9L, 0L)
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 998L 7L 4L (1002L, 0L)
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 7L 4L 6L (11L, 2L)
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 0L 500L 0L (0L, 0L)
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 0L 1L 1L (1L, 0L)
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 997L 2L 10L (999L, 8L)
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 1000L 999L 998L (1998L, 0L)
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 997L 999L 0L (997L, 0L)
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 998L 7L 10L (1005L, 3L)
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 500L 500L 500L (1000L, 0L)
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 997L 0L 3L (997L, 3L)
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 0L 0L 999L (0L, 999L)
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 4L 999L 4L (8L, 0L)
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 9L 0L 7L (9L, 7L)
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 5L 7L 5L (10L, 0L)
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 1000L 6L 998L (1006L, 992L)
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 2L 10L 10L (12L, 0L)
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 6L 2L 499L (8L, 497L)
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 999L 2L 7L (1001L, 5L)
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 999L 999L 999L (1998L, 0L)
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 5L 10L 500L (15L, 490L)
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 10L 10L 10L (20L, 0L)
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 3L 10L 4L (7L, 0L)
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 3L 1000L 2L (5L, 0L)
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 0L 499L 0L (0L, 0L)
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 999L 6L 5L (1004L, 0L)
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 9L 999L 7L (16L, 0L)
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 9L 999L 4L (13L, 0L)
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 500L 10L 500L (510L, 490L)
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 999L 5L 2L (1001L, 0L)
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 6L 6L 6L (12L, 0L)
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 998L 10L 10L (1008L, 0L)
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 5L 10L 1000L (15L, 990L)
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 499L 1L 5L (500L, 4L)
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 1L 9L 0L (1L, 0L)
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 0L 6L 7L (6L, 1L)
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 11L 6L 11L (17L, 5L)
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 11L 5L 5L (16L, 0L)
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 7L 0L 10L (7L, 10L)
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 0L 7L 7L (7L, 0L)
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 0L 5L 5L (5L, 0L)
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 10L 499L 500L (509L, 1L)
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 1L 499L 6L (7L, 0L)
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 6L 1L 7L (7L, 6L)
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 7L 0L 499L (7L, 499L)
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 999L 7L 10L (1006L, 3L)
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 0L 999L 4L (4L, 0L)
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 1000L 4L 998L (1004L, 994L)
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 2L 3L 1L (3L, 0L)
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 999L 2L 998L (1001L, 996L)
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 1L 10L 1L (2L, 0L)
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 999L 999L 11L (1010L, 0L)
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 1000L 0L 0L (1000L, 0L)
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 6L 5L 1000L (11L, 995L)
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 11L 11L 6L (17L, 0L)
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 3L 499L 500L (502L, 1L)
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 0L 500L 6L (6L, 0L)
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 0L 1000L 1000L (1000L, 0L)
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 1000L 0L 1000L (1000L, 1000L)
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 500L 500L 800L (1000L, 300L)
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 500L 500L 499L (999L, 0L)
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 1000L 1000L 500L (1500L, 0L)
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 1000L 0L 500L (1000L, 500L)
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 250L 750L 300L (550L, 0L)
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 800L 300L 600L (1100L, 300L)
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 300L 700L 200L (500L, 0L)
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 200L 0L 1L (200L, 1L)
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 300L 1000L 600L (900L, 0L)
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 500L 801L 801L (1301L, 0L)
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 800L 0L 600L (800L, 600L)
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 800L 0L 599L (800L, 599L)
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 800L 601L 600L (1400L, 0L)
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 800L 700L 600L (1400L, 0L)
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 801L 500L 499L (1300L, 0L)
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 800L 1L 600L (801L, 599L)
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 800L 601L 599L (1399L, 0L)
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 1000L 801L 0L (1000L, 0L)
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 500L 501L 500L (1000L, 0L)
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 501L 501L 501L (1002L, 0L)
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 599L 501L 501L (1100L, 0L)
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 801L 499L 801L (1300L, 302L)
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 501L 500L 700L (1001L, 200L)
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 800L 700L 201L (1001L, 0L)
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 499L 800L 499L (998L, 0L)
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 1000L 500L 500L (1500L, 0L)
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 1000L 500L 1000L (1500L, 500L)
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 500L 500L 498L (998L, 0L)
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 601L 600L 499L (1100L, 0L)
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 1000L 1000L 1000L (2000L, 0L)
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 250L 250L 600L (500L, 350L)
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 1L 601L 600L (601L, 0L)
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 1000L 801L 801L (1801L, 0L)
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 498L 1000L 1000L (1498L, 0L)
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 250L 201L 600L (451L, 399L)
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 801L 801L 801L (1602L, 0L)
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 200L 1L 1L (201L, 0L)
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 599L 501L 600L (1100L, 99L)
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 800L 202L 201L (1001L, 0L)
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 800L 600L 700L (1400L, 100L)
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 700L 800L 600L (1300L, 0L)
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 499L 800L 500L (999L, 0L)
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 1000L 0L 1L (1000L, 1L)
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 800L 801L 500L (1300L, 0L)
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 800L 600L 800L (1400L, 200L)
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 501L 749L 750L (1250L, 1L)
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 600L 749L 750L (1349L, 1L)
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 500L 800L 749L (1249L, 0L)
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 501L 501L 500L (1001L, 0L)
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 501L 502L 499L (1000L, 0L)
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 799L 601L 600L (1399L, 0L)
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 501L 749L 0L (501L, 0L)
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 600L 499L 601L (1099L, 102L)
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 600L 749L 0L (600L, 0L)
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 0L 600L 499L (499L, 0L)
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 300L 1000L 300L (600L, 0L)
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 1L 801L 599L (600L, 0L)
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 1L 599L 599L (600L, 0L)
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 1000L 800L 801L (1800L, 1L)
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 601L 601L 499L (1100L, 0L)
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 600L 1000L 600L (1200L, 0L)
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 1000L 1000L 998L (1998L, 0L)
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 700L 800L 500L (1200L, 0L)
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 750L 750L 300L (1050L, 0L)
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 800L 202L 250L (1002L, 48L)
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 800L 300L 800L (1100L, 500L)
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 201L 750L 1000L (951L, 250L)
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 249L 700L 250L (499L, 0L)
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 700L 749L 600L (1300L, 0L)
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 499L 500L 500L (999L, 0L)
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 600L 601L 749L (1201L, 148L)
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 601L 600L 601L (1201L, 1L)
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 601L 601L 601L (1202L, 0L)
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 501L 748L 0L (501L, 0L)
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 300L 200L 300L (500L, 100L)
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 799L 1L 600L (800L, 599L)
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 1000L 997L 998L (1997L, 1L)
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 499L 700L 499L (998L, 0L)
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 1L 600L 599L (600L, 0L)
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 599L 600L 601L (1199L, 1L)
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 500L 748L 501L (1001L, 0L)
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 601L 997L 501L (1102L, 0L)
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 600L 800L 503L (1103L, 0L)
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 799L 600L 499L (1298L, 0L)
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 500L 500L 998L (1000L, 498L)
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 800L 801L 700L (1500L, 0L)
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 501L 799L 502L (1003L, 0L)
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 700L 249L 699L (949L, 450L)
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 499L 499L 800L (998L, 301L)
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 599L 200L 601L (799L, 401L)
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 801L 600L 599L (1400L, 0L)
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 0L 700L 600L (600L, 0L)
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 503L 1L 1L (504L, 0L)
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 700L 501L 748L (1201L, 247L)
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 202L 0L 1000L (202L, 1000L)
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 500L 500L 750L (1000L, 250L)
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 1L 801L 500L (501L, 0L)
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 251L 250L 200L (451L, 0L)
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 800L 500L 498L (1298L, 0L)
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 801L 800L 500L (1301L, 0L)
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 800L 201L 201L (1001L, 0L)
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 750L 1000L 600L (1350L, 0L)
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 498L 599L 600L (1097L, 1L)
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 1L 600L 1L (2L, 0L)
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 1000L 800L 0L (1000L, 0L)
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 500L 1L 504L (501L, 503L)
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 498L 599L 498L (996L, 0L)
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 749L 700L 600L (1349L, 0L)
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 1000L 1L 600L (1001L, 599L)
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 601L 599L 499L (1100L, 0L)
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 201L 801L 801L (1002L, 0L)
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 748L 0L 501L (748L, 501L)
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 251L 499L 498L (749L, 0L)
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 1000L 999L 1000L (1999L, 1L)
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 498L 499L 800L (997L, 301L)
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 801L 1L 1000L (802L, 999L)
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 0L 999L 999L (999L, 0L)
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 500L 498L 500L (998L, 2L)
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 800L 500L 799L (1300L, 299L)
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 998L 801L 998L (1799L, 197L)
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 497L 1000L 1000L (1497L, 0L)
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 300L 800L 800L (1100L, 0L)
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 749L 1L 503L (750L, 502L)
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 801L 1L 1L (802L, 0L)
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 0L 801L 599L (599L, 0L)
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 200L 0L 503L (200L, 503L)
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 600L 700L 700L (1300L, 0L)
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 998L 499L 500L (1497L, 1L)
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 748L 0L 0L (748L, 0L)
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 1000L 500L 504L (1500L, 4L)
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 504L 249L 599L (753L, 350L)
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 700L 800L 1L (701L, 0L)
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 502L 501L 500L (1002L, 0L)
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 0L 1L 501L (1L, 500L)
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 801L 1L 498L (802L, 497L)
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 1L 999L 599L (600L, 0L)
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 700L 499L 500L (1199L, 1L)
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 750L 1000L 201L (951L, 0L)
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 999L 502L 999L (1501L, 497L)
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 600L 999L 700L (1300L, 0L)
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 600L 601L 599L (1199L, 0L)
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 1L 802L 599L (600L, 0L)
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 0L 600L 800L (600L, 200L)
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 501L 800L 749L (1250L, 0L)
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 601L 997L 601L (1202L, 0L)
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 800L 600L 499L (1299L, 0L)
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 800L 500L 500L (1300L, 0L)
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 801L 498L 801L (1299L, 303L)
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 998L 601L 601L (1599L, 0L)
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 250L 249L 250L (499L, 1L)
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 997L 601L 601L (1598L, 0L)
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 800L 800L 800L (1600L, 0L)
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 800L 201L 800L (1001L, 599L)
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 801L 201L 201L (1002L, 0L)
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 501L 500L 501L (1001L, 1L)
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 749L 2L 2L (751L, 0L)
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 599L 749L 1000L (1348L, 251L)
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 250L 250L 250L (500L, 0L)
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 600L 500L 500L (1100L, 0L)
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 600L 1000L 1000L (1600L, 0L)
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 498L 499L 599L (997L, 100L)
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 999L 1000L 1000L (1999L, 0L)
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 1000L 1L 1000L (1001L, 999L)
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 299L 249L 600L (548L, 351L)
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 498L 800L 799L (1297L, 0L)
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 749L 699L 749L (1448L, 50L)
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 799L 800L 800L (1599L, 0L)
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 750L 600L 750L (1350L, 150L)
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 602L 600L 602L (1202L, 2L)
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 500L 500L 251L (751L, 0L)
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 499L 501L 700L (1000L, 199L)
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 750L 1000L 750L (1500L, 0L)
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 750L 801L 602L (1352L, 0L)
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 0L 800L 0L (0L, 0L)
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 499L 498L 499L (997L, 1L)
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 500L 504L 504L (1004L, 0L)
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 500L 501L 501L (1001L, 0L)
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 501L 500L 499L (1000L, 0L)
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 599L 503L 502L (1101L, 0L)
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 498L 499L 499L (997L, 0L)
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 1000L 500L 501L (1500L, 1L)
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 1L 1L 600L (2L, 599L)
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 202L 251L 501L (453L, 250L)
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 601L 601L 600L (1201L, 0L)
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 799L 2L 800L (801L, 798L)
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 999L 1000L 0L (999L, 0L)
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 2L 997L 997L (999L, 0L)
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 249L 997L 498L (747L, 0L)
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 999L 799L 799L (1798L, 0L)
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 801L 800L 499L (1300L, 0L)
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 250L 599L 801L (849L, 202L)
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 201L 201L 201L (402L, 0L)
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 498L 504L 800L (1002L, 296L)
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 747L 699L 601L (1348L, 0L)
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 1000L 1000L 997L (1997L, 0L)
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 998L 499L 601L (1497L, 102L)
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 500L 501L 498L (998L, 0L)
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 0L 499L 599L (499L, 100L)
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 1000L 999L 799L (1799L, 0L)
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 602L 601L 749L (1203L, 148L)
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 498L 300L 499L (798L, 199L)
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 2L 200L 503L (202L, 303L)
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 251L 800L 202L (453L, 0L)
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 499L 601L 499L (998L, 0L)
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 0L 1000L 999L (999L, 0L)
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 800L 801L 1L (801L, 0L)
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 0L 500L 1000L (500L, 500L)
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 500L 497L 500L (997L, 3L)
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 601L 802L 601L (1202L, 0L)
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 0L 801L 801L (801L, 0L)
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 1L 499L 498L (499L, 0L)
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 501L 502L 501L (1002L, 0L)
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 996L 500L 601L (1496L, 101L)
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 800L 602L 600L (1400L, 0L)
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 250L 801L 599L (849L, 0L)
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 800L 300L 802L (1100L, 502L)
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 502L 503L 500L (1002L, 0L)
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 1L 600L 600L (601L, 0L)
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 198L 0L 996L (198L, 996L)
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 602L 602L 699L (1204L, 97L)
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 500L 250L 499L (750L, 249L)
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 602L 500L 502L (1102L, 2L)
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 0L 600L 0L (0L, 0L)
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 2L 503L 503L (505L, 0L)
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 202L 750L 1000L (952L, 250L)
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 504L 1000L 1000L (1504L, 0L)
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 499L 1000L 700L (1199L, 0L)
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 802L 801L 998L (1603L, 197L)
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 499L 499L 500L (998L, 1L)
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 1000L 1L 250L (1001L, 249L)
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 601L 202L 499L (803L, 297L)
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 799L 250L 250L (1049L, 0L)
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 501L 800L 750L (1251L, 0L)
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 499L 499L 299L (798L, 0L)
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 599L 1000L 600L (1199L, 0L)
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 2L 202L 497L (204L, 295L)
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 499L 503L 499L (998L, 0L)
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 201L 1000L 201L (402L, 0L)
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 299L 800L 800L (1099L, 0L)
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 750L 802L 749L (1499L, 0L)
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 251L 251L 200L (451L, 0L)
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 748L 801L 801L (1549L, 0L)
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 300L 200L 200L (500L, 0L)
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 500L 748L 499L (999L, 0L)
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 251L 800L 600L (851L, 0L)
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 601L 300L 802L (901L, 502L)
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 802L 499L 800L (1301L, 301L)
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 700L 1000L 1000L (1700L, 0L)
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 202L 201L 202L (403L, 1L)
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 1L 1000L 599L (600L, 0L)
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 601L 250L 499L (851L, 249L)
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 501L 799L 748L (1249L, 0L)
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 200L 1000L 500L (700L, 0L)
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 1L 300L 600L (301L, 300L)
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 802L 802L 602L (1404L, 0L)
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 500L 503L 504L (1003L, 1L)
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 750L 501L 750L (1251L, 249L)
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 251L 202L 1000L (453L, 798L)
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 299L 501L 799L (800L, 298L)
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 800L 800L 497L (1297L, 0L)
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 700L 201L 201L (901L, 0L)
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 502L 249L 250L (751L, 1L)
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 999L 504L 0L (999L, 0L)
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 299L 503L 502L (801L, 0L)
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 747L 499L 499L (1246L, 0L)
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 1L 800L 500L (501L, 0L)
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 200L 0L 200L (200L, 200L)
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 0L 999L 0L (0L, 0L)
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 202L 499L 800L (701L, 301L)
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 800L 501L 498L (1298L, 0L)
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 600L 500L 499L (1099L, 0L)
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 200L 750L 1000L (950L, 250L)
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 500L 999L 799L (1299L, 0L)
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 749L 600L 600L (1349L, 0L)
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 501L 749L 501L (1002L, 0L)
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 800L 800L 200L (1000L, 0L)
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 700L 699L 700L (1399L, 1L)
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 250L 249L 1000L (499L, 751L)
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 999L 502L 700L (1501L, 198L)
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 498L 498L 599L (996L, 101L)
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 500L 500L 503L (1000L, 3L)
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 801L 201L 200L (1001L, 0L)
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 800L 801L 800L (1600L, 0L)
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 598L 499L 599L (1097L, 100L)
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 750L 999L 750L (1500L, 0L)
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 497L 750L 999L (1247L, 249L)
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 999L 499L 500L (1498L, 1L)
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 599L 600L 599L (1198L, 0L)
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 500L 500L 253L (753L, 0L)
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 700L 701L 1000L (1401L, 299L)
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 201L 800L 602L (803L, 0L)
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 201L 499L 251L (452L, 0L)
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 501L 999L 501L (1002L, 0L)
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 997L 997L 2L (999L, 0L)
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 1000L 502L 501L (1501L, 0L)
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 501L 502L 800L (1003L, 298L)
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 750L 750L 750L (1500L, 0L)
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 748L 0L 999L (748L, 999L)
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 298L 501L 799L (799L, 298L)
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 599L 0L 999L (599L, 999L)
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 501L 600L 501L (1002L, 0L)
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 299L 498L 501L (797L, 3L)
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 1L 802L 802L (803L, 0L)
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 1000L 1000L 700L (1700L, 0L)
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 599L 501L 599L (1100L, 98L)
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 501L 500L 500L (1001L, 0L)
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 1L 501L 500L (501L, 0L)
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 801L 800L 602L (1403L, 0L)
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 600L 602L 602L (1202L, 0L)
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 748L 801L 748L (1496L, 0L)
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 500L 699L 699L (1199L, 0L)
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 202L 501L 501L (703L, 0L)
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 600L 603L 2L (602L, 0L)
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 997L 998L 998L (1995L, 0L)
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 801L 602L 602L (1403L, 0L)
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 249L 998L 250L (499L, 0L)
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 499L 250L 250L (749L, 0L)
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 499L 198L 749L (697L, 551L)
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 602L 799L 602L (1204L, 0L)
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 601L 600L 298L (899L, 0L)
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 499L 598L 599L (1097L, 1L)
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 498L 498L 499L (996L, 1L)
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 0L 497L 504L (497L, 7L)
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 200L 748L 1L (201L, 0L)
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 497L 504L 497L (994L, 0L)
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 501L 0L 1L (501L, 1L)
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 499L 250L 251L (749L, 1L)
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 1000L 999L 999L (1999L, 0L)
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 1000L 999L 500L (1500L, 0L)
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 801L 601L 599L (1400L, 0L)
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 601L 600L 599L (1200L, 0L)
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 1L 500L 1L (2L, 0L)
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 998L 502L 700L (1500L, 198L)
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 200L 1L 504L (201L, 503L)
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 749L 202L 202L (951L, 0L)
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 997L 500L 500L (1497L, 0L)
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 503L 501L 500L (1003L, 0L)
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 1L 1000L 200L (201L, 0L)
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 750L 599L 751L (1349L, 152L)
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 1L 500L 503L (501L, 3L)
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 498L 750L 498L (996L, 0L)
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 800L 2L 1L (801L, 0L)
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 599L 600L 600L (1199L, 0L)
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 699L 502L 300L (999L, 0L)
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 998L 999L 999L (1997L, 0L)
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 500L 801L 499L (999L, 0L)
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 198L 600L 498L (696L, 0L)
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 200L 748L 200L (400L, 0L)
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 499L 801L 299L (798L, 0L)
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 0L 501L 501L (501L, 0L)
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 200L 201L 201L (401L, 0L)
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 2L 801L 1L (3L, 0L)
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 700L 803L 0L (700L, 0L)
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 501L 253L 501L (754L, 248L)
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 500L 501L 799L (1001L, 298L)
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 1L 699L 1L (2L, 0L)
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 503L 250L 1L (504L, 0L)
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 701L 501L 748L (1202L, 247L)
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 499L 600L 600L (1099L, 0L)
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 602L 602L 602L (1204L, 0L)
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 0L 600L 801L (600L, 201L)
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 600L 599L 803L (1199L, 204L)
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 601L 601L 750L (1202L, 149L)
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 700L 701L 600L (1300L, 0L)
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 201L 501L 749L (702L, 248L)
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 503L 801L 998L (1304L, 197L)
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 499L 299L 299L (798L, 0L)
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 300L 800L 803L (1100L, 3L)
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 801L 802L 801L (1602L, 0L)
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 499L 499L 499L (998L, 0L)
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 499L 700L 498L (997L, 0L)
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 598L 599L 502L (1100L, 0L)
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 601L 1L 751L (602L, 750L)
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 802L 801L 300L (1102L, 0L)
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 799L 800L 600L (1399L, 0L)
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 500L 503L 503L (1003L, 0L)
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 1L 1000L 1L (2L, 0L)
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 600L 801L 299L (899L, 0L)
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 997L 601L 802L (1598L, 201L)
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 800L 801L 498L (1298L, 0L)
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 201L 799L 201L (402L, 0L)
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 0L 200L 801L (200L, 601L)
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 1000L 997L 997L (1997L, 0L)
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 750L 751L 750L (1500L, 0L)
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 500L 0L 500L (500L, 500L)
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 250L 500L 500L (750L, 0L)
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 799L 747L 799L (1546L, 52L)
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 501L 599L 501L (1002L, 0L)
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 602L 996L 602L (1204L, 0L)
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 601L 599L 0L (601L, 0L)
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 502L 700L 700L (1202L, 0L)
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 800L 1L 800L (801L, 799L)
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 199L 200L 748L (399L, 548L)
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 1000L 498L 498L (1498L, 0L)
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 298L 1000L 600L (898L, 0L)
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 499L 500L 700L (999L, 200L)
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 200L 202L 499L (402L, 297L)
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 998L 251L 998L (1249L, 747L)
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 700L 249L 700L (949L, 451L)
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 599L 599L 599L (1198L, 0L)
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 497L 1000L 999L (1496L, 0L)
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 503L 998L 801L (1304L, 0L)
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 799L 601L 599L (1398L, 0L)
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 500L 250L 750L (750L, 500L)
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 599L 251L 500L (850L, 249L)
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 201L 802L 599L (800L, 0L)
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 504L 800L 502L (1006L, 0L)
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 200L 200L 199L (399L, 0L)
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 802L 600L 801L (1402L, 201L)
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 200L 800L 497L (697L, 0L)
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 1L 1000L 0L (1L, 0L)
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 799L 998L 999L (1797L, 1L)
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 801L 201L 603L (1002L, 402L)
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 500L 251L 501L (751L, 250L)
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 253L 498L 504L (751L, 6L)
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 500L 997L 251L (751L, 0L)
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 799L 800L 603L (1402L, 0L)
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 198L 1L 3L (199L, 2L)
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 250L 250L 248L (498L, 0L)
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 997L 751L 999L (1748L, 248L)
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 600L 503L 502L (1102L, 0L)
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 299L 202L 600L (501L, 398L)
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 503L 250L 502L (753L, 252L)
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 801L 801L 253L (1054L, 0L)
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 500L 1000L 500L (1000L, 0L)
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 248L 249L 701L (497L, 452L)
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 599L 803L 600L (1199L, 0L)
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 1000L 201L 201L (1201L, 0L)
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 802L 500L 503L (1302L, 3L)
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 499L 299L 601L (798L, 302L)
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 2L 1000L 502L (504L, 0L)
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 498L 499L 498L (996L, 0L)
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 199L 498L 600L (697L, 102L)
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 499L 599L 599L (1098L, 0L)
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 0L 803L 800L (800L, 0L)
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 199L 750L 1000L (949L, 250L)
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 801L 500L 498L (1299L, 0L)
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 498L 498L 498L (996L, 0L)
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 201L 202L 1L (202L, 0L)
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 202L 1000L 497L (699L, 0L)
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 2L 200L 750L (202L, 550L)
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 1000L 249L 999L (1249L, 750L)
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 749L 749L 749L (1498L, 0L)
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 800L 600L 250L (1050L, 0L)
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 499L 299L 603L (798L, 304L)
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 501L 748L 748L (1249L, 0L)
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 501L 502L 748L (1003L, 246L)
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 300L 601L 300L (600L, 0L)
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 600L 600L 600L (1200L, 0L)
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 599L 701L 802L (1300L, 101L)
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 0L 200L 800L (200L, 600L)
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 700L 700L 700L (1400L, 0L)
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 999L 601L 599L (1598L, 0L)
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 497L 200L 999L (697L, 799L)
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 1000L 699L 502L (1502L, 0L)
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 501L 599L 800L (1100L, 201L)
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 800L 600L 600L (1400L, 0L)
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 499L 498L 700L (997L, 202L)
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 501L 996L 502L (1003L, 0L)
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 601L 802L 198L (799L, 0L)
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 749L 500L 500L (1249L, 0L)
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 1000L 200L 1L (1001L, 0L)
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 502L 1000L 1000L (1502L, 0L)
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 801L 997L 599L (1400L, 0L)
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 502L 500L 503L (1002L, 3L)
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 249L 802L 249L (498L, 0L)
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 498L 0L 800L (498L, 800L)
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 996L 801L 800L (1796L, 0L)
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 502L 701L 701L (1203L, 0L)
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 499L 298L 251L (750L, 0L)
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 999L 801L 998L (1800L, 197L)
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 748L 253L 799L (1001L, 546L)
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 250L 251L 250L (500L, 0L)
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 500L 499L 0L (500L, 0L)
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 996L 499L 499L (1495L, 0L)
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 749L 748L 249L (998L, 0L)
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 601L 1000L 699L (1300L, 0L)
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 499L 598L 499L (998L, 0L)
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 202L 502L 501L (703L, 0L)
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 600L 299L 751L (899L, 452L)
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 251L 500L 202L (453L, 0L)
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 700L 750L 300L (1000L, 0L)
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 253L 600L 700L (853L, 100L)
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 600L 601L 2L (602L, 0L)
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 799L 250L 799L (1049L, 549L)
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 600L 601L 249L (849L, 0L)
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 600L 299L 299L (899L, 0L)
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 251L 1000L 251L (502L, 0L)
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 504L 751L 751L (1255L, 0L)
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 498L 198L 749L (696L, 551L)
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 799L 250L 1L (800L, 0L)
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 201L 250L 503L (451L, 253L)
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 501L 502L 600L (1003L, 98L)
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 997L 998L 999L (1995L, 1L)
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 600L 202L 2L (602L, 0L)
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 499L 801L 501L (1000L, 0L)
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 699L 802L 801L (1500L, 0L)
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 1L 599L 1L (2L, 0L)
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 499L 599L 3L (502L, 0L)
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 799L 799L 799L (1598L, 0L)
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 600L 201L 201L (801L, 0L)
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 1000L 600L 600L (1600L, 0L)
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 0L 1000L 0L (0L, 0L)
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 1000L 1000L 0L (1000L, 0L)
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 0L 0L 1000L (0L, 1000L)
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 300L 600L 600L (900L, 0L)
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 500L 1000L 0L (500L, 0L)
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 600L 700L 600L (1200L, 0L)
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 250L 750L 250L (500L, 0L)
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 299L 701L 200L (499L, 0L)
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 1000L 500L 800L (1500L, 300L)
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 700L 702L 600L (1300L, 0L)
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 200L 500L 498L (698L, 0L)
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 299L 499L 800L (798L, 301L)
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 800L 300L 299L (1099L, 0L)
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 200L 498L 498L (698L, 0L)
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 500L 299L 800L (799L, 501L)
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 999L 1000L 702L (1701L, 0L)
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 301L 600L 600L (901L, 0L)
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 1000L 800L 800L (1800L, 0L)
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 1000L 600L 0L (1000L, 0L)
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 800L 200L 800L (1000L, 600L)
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 800L 300L 200L (1000L, 0L)
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 800L 300L 250L (1050L, 0L)
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 700L 499L 600L (1199L, 101L)
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 800L 701L 200L (1000L, 0L)
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 500L 800L 499L (999L, 0L)
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 498L 500L 700L (998L, 200L)
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 199L 800L 500L (699L, 0L)
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 250L 750L 499L (749L, 0L)
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 299L 499L 300L (599L, 0L)
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 499L 499L 801L (998L, 302L)
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 498L 497L 200L (698L, 0L)
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 500L 300L 300L (800L, 0L)
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 299L 499L 299L (598L, 0L)
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 200L 500L 497L (697L, 0L)
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 700L 701L 750L (1401L, 49L)
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 750L 250L 251L (1000L, 1L)
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 1000L 200L 1000L (1200L, 800L)
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 1000L 599L 500L (1500L, 0L)
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 799L 499L 499L (1298L, 0L)
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 251L 300L 199L (450L, 0L)
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 800L 500L 800L (1300L, 300L)
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 299L 300L 300L (599L, 0L)
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 300L 200L 800L (500L, 600L)
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 497L 200L 497L (697L, 297L)
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 200L 800L 800L (1000L, 0L)
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 501L 299L 800L (800L, 501L)
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 199L 999L 999L (1198L, 0L)
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 300L 600L 601L (900L, 1L)
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 499L 499L 799L (998L, 300L)
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 600L 800L 600L (1200L, 0L)
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 200L 500L 1000L (700L, 500L)
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 500L 599L 500L (1000L, 0L)
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 999L 0L 1000L (999L, 1000L)
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 199L 299L 299L (498L, 0L)
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 700L 702L 801L (1402L, 99L)
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 800L 497L 702L (1297L, 205L)
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 750L 298L 299L (1048L, 1L)
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 250L 499L 499L (749L, 0L)
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 701L 1000L 700L (1401L, 0L)
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 500L 800L 700L (1200L, 0L)
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 600L 599L 600L (1199L, 1L)
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 500L 250L 498L (750L, 248L)
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 799L 499L 799L (1298L, 300L)
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 200L 199L 1000L (399L, 801L)
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 499L 800L 800L (1299L, 0L)
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 200L 497L 200L (400L, 0L)
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 199L 298L 299L (497L, 1L)
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 199L 1000L 0L (199L, 0L)
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 199L 500L 700L (699L, 200L)
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 1000L 600L 498L (1498L, 0L)
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 599L 499L 800L (1098L, 301L)
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 499L 501L 499L (998L, 0L)
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 299L 1000L 0L (299L, 0L)
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 300L 300L 300L (600L, 0L)
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 299L 701L 599L (898L, 0L)
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 199L 198L 199L (397L, 1L)
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 501L 496L 200L (701L, 0L)
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 801L 750L 498L (1299L, 0L)
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 251L 0L 0L (251L, 0L)
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 500L 999L 999L (1499L, 0L)
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 999L 999L 702L (1701L, 0L)
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 200L 199L 200L (399L, 1L)
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 999L 701L 700L (1699L, 0L)
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 799L 300L 800L (1099L, 500L)
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 700L 701L 700L (1400L, 0L)
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 500L 499L 499L (999L, 0L)
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 601L 1000L 800L (1401L, 0L)
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 801L 200L 801L (1001L, 601L)
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 999L 599L 500L (1499L, 0L)
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 600L 198L 799L (798L, 601L)
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 1000L 1000L 495L (1495L, 0L)
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 799L 199L 500L (998L, 301L)
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 800L 301L 600L (1101L, 299L)
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 500L 301L 500L (801L, 199L)
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 298L 800L 298L (596L, 0L)
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 800L 200L 700L (1000L, 500L)
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 501L 799L 799L (1300L, 0L)
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 298L 800L 599L (897L, 0L)
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 251L 300L 0L (251L, 0L)
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 1000L 199L 251L (1199L, 52L)
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 498L 1000L 799L (1297L, 0L)
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 999L 702L 700L (1699L, 0L)
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 300L 1000L 1000L (1300L, 0L)
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 252L 300L 0L (252L, 0L)
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 500L 1000L 799L (1299L, 0L)
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 300L 301L 300L (600L, 0L)
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 500L 1000L 199L (699L, 0L)
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 702L 800L 800L (1502L, 0L)
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 500L 299L 300L (799L, 1L)
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 701L 700L 801L (1401L, 101L)
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 999L 600L 600L (1599L, 0L)
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 0L 601L 498L (498L, 0L)
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 299L 1000L 1L (300L, 0L)
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 502L 701L 599L (1101L, 0L)
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 500L 801L 800L (1300L, 0L)
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 800L 500L 801L (1300L, 301L)
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 1000L 799L 500L (1500L, 0L)
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 199L 200L 199L (398L, 0L)
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 199L 0L 199L (199L, 199L)
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 801L 702L 801L (1503L, 99L)
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 999L 600L 999L (1599L, 399L)
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 199L 749L 499L (698L, 0L)
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 301L 300L 301L (601L, 1L)
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 700L 298L 702L (998L, 404L)
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 300L 300L 502L (600L, 202L)
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 801L 703L 800L (1504L, 97L)
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 200L 199L 497L (399L, 298L)
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 749L 299L 800L (1048L, 501L)
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 250L 500L 499L (749L, 0L)
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 501L 703L 500L (1001L, 0L)
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 702L 1000L 1000L (1702L, 0L)
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 800L 199L 800L (999L, 601L)
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 700L 600L 600L (1300L, 0L)
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 600L 599L 599L (1199L, 0L)
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 999L 999L 1000L (1998L, 1L)
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 1000L 200L 799L (1200L, 599L)
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 999L 800L 750L (1749L, 0L)
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 299L 298L 701L (597L, 403L)
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 200L 301L 801L (501L, 500L)
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 502L 500L 502L (1002L, 2L)
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 250L 500L 498L (748L, 0L)
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 199L 198L 198L (397L, 0L)
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 800L 199L 250L (999L, 51L)
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 252L 300L 299L (551L, 0L)
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 701L 250L 700L (951L, 450L)
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 500L 499L 800L (999L, 301L)
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 0L 0L 500L (0L, 500L)
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 250L 499L 198L (448L, 0L)
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 300L 599L 300L (600L, 0L)
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 499L 703L 499L (998L, 0L)
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 499L 801L 999L (1300L, 198L)
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 499L 500L 499L (998L, 0L)
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 800L 300L 497L (1100L, 197L)
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 500L 299L 801L (799L, 502L)
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 999L 200L 999L (1199L, 799L)
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 1000L 499L 499L (1499L, 0L)
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 201L 200L 799L (401L, 599L)
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 199L 601L 500L (699L, 0L)
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 600L 1000L 0L (600L, 0L)
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 201L 200L 499L (401L, 299L)
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 1000L 199L 298L (1199L, 99L)
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 0L 200L 0L (0L, 0L)
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 252L 300L 253L (505L, 0L)
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 300L 0L 200L (300L, 200L)
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 200L 499L 201L (401L, 0L)
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 1000L 199L 499L (1199L, 300L)
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 301L 0L 500L (301L, 500L)
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 300L 800L 300L (600L, 0L)
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 1000L 749L 1000L (1749L, 251L)
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 599L 500L 500L (1099L, 0L)
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 251L 800L 800L (1051L, 0L)
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 800L 496L 702L (1296L, 206L)
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 199L 601L 199L (398L, 0L)
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 298L 496L 298L (596L, 0L)
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 299L 300L 0L (299L, 0L)
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 201L 499L 799L (700L, 300L)
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 700L 500L 599L (1200L, 99L)
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 501L 802L 801L (1302L, 0L)
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 750L 249L 251L (999L, 2L)
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 497L 298L 750L (795L, 452L)
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 503L 701L 599L (1102L, 0L)
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 500L 799L 500L (1000L, 0L)
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 500L 599L 599L (1099L, 0L)
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 504L 250L 504L (754L, 254L)
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 601L 299L 1L (602L, 0L)
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 602L 500L 601L (1102L, 101L)
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 502L 502L 502L (1004L, 0L)
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 300L 701L 700L (1000L, 0L)
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 299L 799L 500L (799L, 0L)
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 198L 198L 198L (396L, 0L)
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 504L 200L 500L (704L, 300L)
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 502L 0L 0L (502L, 0L)
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 600L 699L 600L (1200L, 0L)
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 600L 700L 602L (1202L, 0L)
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 301L 499L 301L (602L, 0L)
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 200L 1000L 200L (400L, 0L)
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 200L 500L 299L (499L, 0L)
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 500L 499L 500L (999L, 1L)
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 499L 301L 499L (800L, 198L)
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 500L 298L 800L (798L, 502L)
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 500L 800L 800L (1300L, 0L)
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 701L 600L 700L (1301L, 100L)
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 999L 500L 799L (1499L, 299L)
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 300L 199L 198L (498L, 0L)
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 200L 201L 199L (399L, 0L)
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 199L 250L 499L (449L, 249L)
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 702L 749L 701L (1403L, 0L)
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 600L 999L 999L (1599L, 0L)
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 801L 500L 801L (1301L, 301L)
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 299L 599L 299L (598L, 0L)
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 200L 800L 799L (999L, 0L)
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 799L 198L 301L (997L, 103L)
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 600L 700L 699L (1299L, 0L)
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 1000L 199L 300L (1199L, 101L)
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 199L 496L 599L (695L, 103L)
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 599L 499L 499L (1098L, 0L)
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 502L 500L 500L (1002L, 0L)
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 1000L 199L 999L (1199L, 800L)
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 502L 498L 498L (1000L, 0L)
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 495L 500L 1000L (995L, 500L)
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 299L 299L 299L (598L, 0L)
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 299L 298L 1L (300L, 0L)
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 300L 600L 599L (899L, 0L)
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 503L 503L 503L (1006L, 0L)
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 505L 504L 504L (1009L, 0L)
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 497L 253L 498L (750L, 245L)
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 600L 600L 699L (1200L, 99L)
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 501L 802L 701L (1202L, 0L)
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 250L 200L 999L (450L, 799L)
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 1L 300L 0L (1L, 0L)
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 800L 198L 301L (998L, 103L)
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 701L 702L 1000L (1403L, 298L)
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 301L 600L 599L (900L, 0L)
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 197L 498L 198L (395L, 0L)
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 499L 0L 298L (499L, 298L)
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 502L 300L 300L (802L, 0L)
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 600L 699L 700L (1299L, 1L)
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 500L 498L 498L (998L, 0L)
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 999L 800L 800L (1799L, 0L)
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 199L 499L 301L (500L, 0L)
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 999L 703L 601L (1600L, 0L)
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 301L 0L 1000L (301L, 1000L)
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 701L 599L 197L (898L, 0L)
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 1000L 1000L 298L (1298L, 0L)
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 252L 602L 602L (854L, 0L)
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 199L 198L 699L (397L, 501L)
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 500L 701L 301L (801L, 0L)
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 602L 750L 602L (1204L, 0L)
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 799L 998L 300L (1099L, 0L)
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 500L 799L 505L (1005L, 0L)
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 497L 504L 298L (795L, 0L)
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 999L 999L 601L (1600L, 0L)
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 503L 498L 700L (1001L, 202L)
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 801L 800L 800L (1601L, 0L)
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 599L 0L 598L (599L, 598L)
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 299L 499L 499L (798L, 0L)
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 500L 198L 799L (698L, 601L)
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 198L 198L 599L (396L, 401L)
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 300L 251L 198L (498L, 0L)
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 201L 499L 499L (700L, 0L)
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 249L 200L 302L (449L, 102L)
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 0L 800L 800L (800L, 0L)
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 299L 1L 299L (300L, 298L)
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 200L 750L 496L (696L, 0L)
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 250L 300L 800L (550L, 500L)
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 748L 748L 748L (1496L, 0L)
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 298L 499L 499L (797L, 0L)
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 799L 199L 199L (998L, 0L)
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 499L 201L 201L (700L, 0L)
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 301L 703L 500L (801L, 0L)
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 497L 500L 700L (997L, 200L)
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 600L 599L 300L (900L, 0L)
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 599L 802L 499L (1098L, 0L)
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 299L 801L 300L (599L, 0L)
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 300L 1L 200L (301L, 199L)
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 250L 500L 497L (747L, 0L)
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 1000L 799L 799L (1799L, 0L)
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 199L 500L 199L (398L, 0L)
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 200L 201L 200L (400L, 0L)
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 501L 500L 801L (1001L, 301L)
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 505L 699L 700L (1204L, 1L)
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 701L 1000L 799L (1500L, 0L)
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 599L 499L 0L (599L, 0L)
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 701L 801L 701L (1402L, 0L)
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 200L 749L 499L (699L, 0L)
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 501L 701L 701L (1202L, 0L)
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 199L 750L 496L (695L, 0L)
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 252L 251L 198L (450L, 0L)
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 802L 702L 801L (1504L, 99L)
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 700L 999L 702L (1402L, 0L)
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 800L 200L 801L (1000L, 601L)
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 200L 200L 252L (400L, 52L)
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 750L 498L 801L (1248L, 303L)
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 1000L 200L 300L (1200L, 100L)
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 800L 300L 799L (1100L, 499L)
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 499L 499L 198L (697L, 0L)
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 299L 298L 299L (597L, 1L)
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 298L 300L 299L (597L, 0L)
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 699L 598L 599L (1297L, 1L)
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 198L 799L 799L (997L, 0L)
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 498L 802L 499L (997L, 0L)
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 253L 602L 602L (855L, 0L)
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 749L 499L 198L (947L, 0L)
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 699L 700L 599L (1298L, 0L)
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 303L 500L 500L (803L, 0L)
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 999L 500L 800L (1499L, 300L)
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 301L 299L 300L (600L, 1L)
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 599L 500L 501L (1099L, 1L)
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 498L 497L 496L (994L, 0L)
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 299L 0L 300L (299L, 300L)
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 200L 999L 998L (1198L, 0L)
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 251L 249L 251L (500L, 2L)
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 299L 300L 301L (599L, 1L)
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 703L 701L 599L (1302L, 0L)
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 300L 201L 499L (501L, 298L)
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 502L 501L 800L (1003L, 299L)
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 199L 501L 200L (399L, 0L)
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 750L 499L 198L (948L, 0L)
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 799L 249L 799L (1048L, 550L)
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 800L 748L 748L (1548L, 0L)
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 703L 701L 303L (1006L, 0L)
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 999L 249L 499L (1248L, 250L)
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 499L 253L 301L (752L, 48L)
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 600L 999L 749L (1349L, 0L)
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 0L 499L 799L (499L, 300L)
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 702L 748L 1000L (1450L, 252L)
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 999L 702L 799L (1701L, 97L)
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 0L 300L 498L (300L, 198L)
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 300L 200L 799L (500L, 599L)
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 497L 497L 497L (994L, 0L)
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 251L 748L 500L (751L, 0L)
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 798L 799L 799L (1597L, 0L)
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 801L 800L 799L (1600L, 0L)
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 199L 501L 199L (398L, 0L)
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 999L 0L 251L (999L, 251L)
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 701L 750L 499L (1200L, 0L)
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 504L 250L 250L (754L, 0L)
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 198L 197L 198L (395L, 1L)
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 199L 499L 199L (398L, 0L)
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 998L 702L 700L (1698L, 0L)
    printfn "ok 949 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 950 801L 505L 505L (1306L, 0L)
    printfn "ok 950 HEP_OK_TOKEN"
    check 951 699L 1000L 700L (1399L, 0L)
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 500L 0L 199L (500L, 199L)
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 750L 700L 700L (1450L, 0L)
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 798L 1000L 1000L (1798L, 0L)
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 998L 502L 801L (1500L, 299L)
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 200L 0L 505L (200L, 505L)
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 599L 497L 599L (1096L, 102L)
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 1000L 998L 800L (1800L, 0L)
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 503L 502L 702L (1005L, 200L)
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 301L 500L 500L (801L, 0L)
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 798L 801L 800L (1598L, 0L)
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 502L 501L 502L (1003L, 1L)
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 1000L 199L 199L (1199L, 0L)
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 500L 250L 600L (750L, 350L)
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 999L 299L 301L (1298L, 2L)
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 501L 500L 250L (751L, 0L)
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 702L 1000L 700L (1402L, 0L)
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 501L 499L 500L (1000L, 1L)
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 700L 600L 200L (900L, 0L)
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 799L 799L 600L (1399L, 0L)
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 298L 500L 500L (798L, 0L)
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 501L 498L 199L (700L, 0L)
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 500L 800L 500L (1000L, 0L)
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 301L 999L 600L (901L, 0L)
    printfn "ok 974 HEP_OK_TOKEN"
    check 975 496L 497L 700L (993L, 203L)
    printfn "ok 975 HEP_OK_TOKEN"
    check 976 504L 1L 200L (505L, 199L)
    printfn "ok 976 HEP_OK_TOKEN"
    check 977 501L 303L 801L (804L, 498L)
    printfn "ok 977 HEP_OK_TOKEN"
    check 978 299L 505L 300L (599L, 0L)
    printfn "ok 978 HEP_OK_TOKEN"
    check 979 500L 299L 500L (799L, 201L)
    printfn "ok 979 HEP_OK_TOKEN"
    check 980 599L 500L 600L (1099L, 100L)
    printfn "ok 980 HEP_OK_TOKEN"
    check 981 299L 600L 299L (598L, 0L)
    printfn "ok 981 HEP_OK_TOKEN"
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
