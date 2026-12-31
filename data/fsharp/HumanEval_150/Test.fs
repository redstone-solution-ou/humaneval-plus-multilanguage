module Test

open System
open Solution

let check (c: int) (n: int64) (x: int64) (y: int64) (expected: int64) : unit =
    let result = xOrY n x y
    if result <> expected then
        failwithf "case %d: xOrY %d %d %d returned %d, expected %d" c n x y result expected

let chunk0000 () =
    check 0 7L 34L 12L 34L
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 15L 8L 5L 5L
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 3L 33L 5212L 33L
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 1259L 3L 52L 3L
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 7919L (-1L) 12L (-1L)
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 3609L 1245L 583L 583L
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 91L 56L 129L 129L
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 6L 34L 1234L 1234L
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 1L 2L 0L 0L
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 2L 2L 0L 2L
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 (-2L) 0L 1L 1L
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 0L 500L 1000L 1000L
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 11L 1L 0L 1L
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 25L (-25L) 25L 25L
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 37L 123L 456L 123L
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 113L 100L 200L 100L
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 17L 5L 9L 5L
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 31L (-5L) 22L (-5L)
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 49L 0L 3L 3L
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 61L 20L 40L 20L
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 100L 99L 200L 200L
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 62L 40L 20L 20L
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 199L 99L 200L 99L
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 5L 100L 5L 100L
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 500L 500L 500L 500L
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 62L 40L 62L 62L
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 25L (-26L) 25L 25L
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 123L 499L 500L 500L
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 17L 9L 17L 9L
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 6L 123L 100L 100L
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 37L 122L 455L 122L
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 37L 123L 25L 123L
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 49L 3L 3L 3L
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 11L 100L 201L 100L
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 6L 100L 100L 100L
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 99L 99L 200L 200L
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 41L 20L 20L 20L
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 36L 456L 37L 37L
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 500L 501L 500L 500L
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 100L 456L 99L 99L
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 500L 500L 501L 501L
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 62L 49L 100L 100L
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 31L 1L 31L 1L
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 1000L 62L 501L 501L
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 (-4L) (-3L) (-26L) (-26L)
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 100L 200L 200L 200L
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 41L 122L 455L 122L
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 100L 19L 200L 200L
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 99L 41L 1L 1L
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 49L (-26L) (-26L) (-26L)
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 99L 99L 99L 99L
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 50L 49L 3L 3L
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 17L 18L 9L 18L
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 6L 1L 100L 100L
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 99L 40L 99L 99L
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 41L 0L 3L 0L
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 31L 500L 22L 500L
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 5L 101L 5L 101L
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 41L 3L (-26L) 3L
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 498L 501L 500L 500L
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 49L (-4L) 3L 3L
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 41L 499L (-26L) 499L
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 (-4L) (-26L) (-26L) (-26L)
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 99L (-25L) 99L 99L
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 26L 25L 26L 26L
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 40L 61L 62L 62L
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 99L 3L 9L 9L
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 41L 199L 24L 199L
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 32L 500L 22L 22L
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 (-3L) (-26L) (-3L) (-3L)
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 31L 32L 22L 32L
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 500L 500L 22L 22L
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 98L 199L 200L 200L
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 113L 200L 200L 200L
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 5L 5L 5L 5L
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 1L 0L 3L 3L
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 501L 456L 37L 37L
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 19L 113L 100L 113L
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 (-28L) (-27L) (-4L) (-4L)
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 38L 122L 455L 455L
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 40L 0L 98L 98L
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 37L 123L 6L 123L
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 19L 200L 200L 200L
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 199L 99L (-5L) 99L
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 499L 5L 20L 5L
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 99L 9L 100L 100L
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 500L 500L 122L 122L
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 50L 36L 3L 3L
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 113L 100L 113L 100L
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 456L 100L 100L 100L
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 0L 456L 37L 37L
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 (-3L) (-3L) 9L 9L
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 48L 0L 499L 499L
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 25L 1000L (-26L) (-26L)
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 100L 31L 1000L 1000L
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 100L 456L 100L 100L
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 25L 27L 25L 25L
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 (-27L) 9L 17L 17L
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 24L 200L 200L 200L
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 32L 31L 31L 31L
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 62L 40L 41L 41L
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 1000L 40L 501L 501L
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 50L 27L (-26L) (-26L)
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 (-3L) 1L 1L 1L
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 40L 62L 62L 62L
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 100L 457L 100L 100L
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 31L 24L 22L 24L
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 21L (-25L) 200L 200L
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 500L 22L 500L 500L
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 41L (-26L) (-26L) (-26L)
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 (-5L) 34L 1234L 1234L
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 0L 2L 0L 0L
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 101L 56L 129L 56L
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 399L 2L 0L 0L
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 7919L 33L 5212L 33L
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 61L (-100L) 50L (-100L)
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 73L 0L 15L 0L
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 101L 17L 0L 17L
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 (-10L) 4L 5L 5L
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 0L 6L 10L 10L
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 (-5L) (-10L) 1234L 1234L
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 1234L 56L 129L 129L
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 10L (-5L) (-5L) (-5L)
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 (-10L) 4L 10L 10L
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 4L 10L 10L 10L
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 (-9L) 4L 5L 5L
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 (-11L) 56L 10L 10L
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 34L (-10L) 34L 34L
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 73L 56L 129L 56L
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 (-9L) (-10L) 4L 4L
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 4L 2L 10L 10L
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 0L 5L 10L 10L
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 (-9L) 5L 5L 5L
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 10L (-4L) (-5L) (-5L)
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 1234L 129L 128L 128L
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 129L 9L 10L 10L
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 (-11L) 56L 56L 56L
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 9L 129L (-5L) (-5L)
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 129L 10L (-10L) (-10L)
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 (-9L) (-10L) (-10L) (-10L)
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 10L (-6L) (-5L) (-5L)
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 (-5L) 56L (-5L) (-5L)
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 (-9L) 6L 0L 0L
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 (-8L) (-9L) 6L 6L
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 101L 129L (-5L) 129L
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 34L (-10L) 50L 50L
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 49L (-100L) 50L 50L
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 34L (-10L) 51L 51L
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 1233L 56L 130L 130L
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 10L 10L 10L 10L
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 34L (-5L) (-5L) (-5L)
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 (-5L) (-5L) 10L 10L
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 129L 1234L 1234L 1234L
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 1234L 1234L 5L 5L
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 (-11L) 4L 5L 5L
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 1234L 129L 1234L 1234L
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 (-7L) 17L 0L 0L
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 6L 128L 10L 10L
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 34L (-7L) 34L 34L
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 (-4L) (-4L) (-5L) (-5L)
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 7919L 33L 7919L 33L
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 0L (-11L) 10L 10L
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 (-7L) 0L 0L 0L
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 (-5L) 129L (-5L) (-5L)
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 56L 56L 129L 129L
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 10L 129L (-5L) (-5L)
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 (-10L) (-11L) (-11L) (-11L)
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 34L 2L 50L 50L
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 (-10L) 34L 35L 35L
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 5L 5212L 1234L 5212L
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 1234L 129L 129L 129L
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 0L 4L 5L 5L
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 17L 129L 56L 129L
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 (-9L) 61L 0L 0L
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 (-8L) 5L 0L 0L
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 4L (-7L) 34L 34L
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 (-7L) 0L (-6L) (-6L)
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 61L 0L 0L 0L
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 129L 56L 129L 129L
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 (-10L) 56L 10L 10L
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 49L 49L 17L 17L
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 6L 6L 6L 6L
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 129L 1235L 1234L 1234L
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 9L 33L 33L 33L
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 (-5L) 34L (-5L) (-5L)
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 (-5L) (-10L) (-5L) (-5L)
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 17L (-5L) (-5L) (-5L)
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 (-10L) 35L 35L 35L
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 2L 9L 50L 9L
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 399L 0L 0L 0L
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 35L 49L 49L 49L
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 5L (-6L) (-5L) (-6L)
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 (-7L) 8L 9L 9L
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 399L 2L 2L 2L
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 1234L 131L 1234L 1234L
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 (-5L) (-5L) (-5L) (-5L)
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 (-100L) (-7L) 0L 0L
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 1234L 129L 15L 15L
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 131L 128L 128L 128L
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 (-4L) 34L 49L 49L
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 (-6L) (-5L) (-5L) (-5L)
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 129L 56L (-6L) (-6L)
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 10L 1234L 8L 8L
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 (-10L) 5L 5L 5L
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 4L 5L 5L 5L
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 17L 5L 5L 5L
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 (-10L) 0L 5L 5L
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 399L 399L 0L 0L
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 129L 5L 5L 5L
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 1234L 4L 0L 0L
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 400L 399L 2L 2L
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 61L 0L 1L 0L
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 128L (-10L) 1234L 1234L
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 (-10L) 131L 34L 34L
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 (-11L) 131L 34L 34L
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 129L 0L (-6L) (-6L)
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 15L (-5L) (-5L) (-5L)
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 10L (-10L) 1234L 1234L
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 49L 48L 5211L 5211L
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 55L 56L 56L 56L
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 (-9L) (-10L) 130L 130L
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 16L 17L 3L 3L
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 34L 51L (-10L) (-10L)
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 (-4L) 10L (-10L) (-10L)
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 (-8L) 8L 9L 9L
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 (-11L) 9L (-11L) (-11L)
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 (-10L) 33L 33L 33L
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 (-9L) 62L 0L 0L
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 (-10L) (-11L) (-10L) (-10L)
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 1233L 399L 74L 74L
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 (-9L) 8L 9L 9L
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 (-4L) 10L (-5L) (-5L)
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 131L 131L 33L 131L
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 (-8L) (-9L) 17L 17L
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 55L 56L 55L 55L
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 6L 17L 2L 2L
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 (-9L) 399L 62L 62L
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 131L (-7L) 1235L (-7L)
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 131L 33L 33L 33L
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 10L 33L 1234L 1234L
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 (-8L) (-9L) 128L 128L
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 (-11L) 129L (-11L) (-11L)
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 9L 0L 9L 9L
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 50L 56L 56L 56L
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 128L (-10L) 7919L 7919L
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 (-9L) (-9L) 6L 6L
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 (-11L) (-10L) 5L 5L
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 49L 50L 50L 50L
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 132L 33L 33L 33L
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 0L 61L 0L 0L
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 129L 128L 127L 127L
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 (-7L) 8L 8L 8L
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 131L 51L 51L 51L
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 (-4L) 128L 9L 9L
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 55L 9L 9L 9L
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 2L 5211L 50L 5211L
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 15L 6L 5L 5L
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 18L 129L 57L 57L
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 2L 2L 50L 2L
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 (-9L) 6L 5L 5L
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 17L 5L 4L 5L
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 16L 33L 18L 18L
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 4L 35L 5L 5L
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 73L (-10L) (-10L) (-10L)
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 34L 35L 5L 5L
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 17L 2L 17L 2L
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 7919L 130L 6L 130L
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 10L 5L 128L 128L
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 399L 129L 128L 128L
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 1234L 1234L 1234L 1234L
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 54L 57L 57L 57L
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 33L 4L 5212L 5212L
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 4L (-10L) 1234L 1234L
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 61L 57L 1L 57L
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 1L 5211L 50L 50L
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 129L 9L 11L 11L
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 (-9L) 62L 62L 62L
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 17L 129L 131L 129L
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 (-10L) 8L 10L 10L
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 127L (-9L) 33L (-9L)
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 62L 0L 0L 0L
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 4L 5212L 56L 56L
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 56L (-11L) 10L 10L
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 74L (-11L) (-11L) (-11L)
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 (-6L) 17L (-7L) (-7L)
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 5L 10L 10L 10L
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 (-100L) 0L 0L 0L
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 3L 0L 15L 0L
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 (-8L) (-10L) 9L 9L
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 17L 1235L 1235L 1235L
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 (-10L) 15L (-10L) (-10L)
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 61L (-100L) (-100L) (-100L)
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 7919L 56L 6L 56L
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 74L 9L 11L 11L
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 33L (-5L) (-5L) (-5L)
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 49L 3L 5211L 5211L
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 (-9L) 62L 399L 399L
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 17L 17L (-7L) 17L
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 (-6L) 131L (-7L) (-7L)
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 62L 0L 1L 1L
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 100L 50L 101L 101L
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 5L (-10L) (-9L) (-10L)
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 35L 35L 35L 35L
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 5L 6L 5L 6L
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 5L 49L 49L 49L
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 (-4L) 49L (-4L) (-4L)
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 (-9L) (-9L) 62L 62L
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 100L 10L (-10L) (-10L)
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 57L 55L 56L 56L
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 5L 128L 6L 128L
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 10L (-9L) 2L 2L
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 57L 17L 17L 17L
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 (-10L) 4L 1233L 1233L
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 (-4L) 128L (-4L) (-4L)
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 1234L 128L 1234L 1234L
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 62L 56L 62L 62L
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 7920L 33L 7919L 7919L
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 399L (-8L) 74L 74L
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 61L 0L 3L 0L
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 0L (-7L) 0L 0L
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 (-1L) 6L 10L 10L
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 72L 0L 34L 34L
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 (-10L) 9L 10L 10L
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 (-10L) 72L 10L 10L
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 (-4L) (-6L) (-6L) (-6L)
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 130L 10L 1235L 1235L
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 10L 129L (-8L) (-8L)
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 48L 10L (-5L) (-5L)
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 56L 0L 0L 0L
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 1234L 1234L 129L 129L
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 72L 17L 0L 0L
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 1234L 36L (-9L) (-9L)
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 10L (-5L) 10L 10L
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 (-11L) (-11L) (-11L) (-11L)
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 (-8L) (-9L) 16L 16L
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 5L 5212L 5L 5212L
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 (-8L) 17L (-8L) (-8L)
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 128L (-10L) 1233L 1233L
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 34L (-10L) 52L 52L
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 72L (-9L) 0L 0L
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 48L 4L 1234L 1234L
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 (-8L) (-11L) 9L 9L
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 (-10L) 50L 10L 10L
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 (-6L) 129L (-5L) (-5L)
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 17L 1235L 6L 1235L
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 (-10L) 1234L (-10L) (-10L)
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 (-9L) 15L (-9L) (-9L)
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 4L 34L (-7L) (-7L)
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 5L 4L 4L 4L
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 1L 2L 2L 2L
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 3L 4L 0L 4L
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 16L 2L 17L 17L
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 1235L (-5L) 1234L 1234L
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 34L 131L 50L 50L
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 17L 399L (-5L) 399L
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 7918L (-5L) (-5L) (-5L)
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 17L 399L 17L 399L
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 14L 128L 18L 18L
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 10L (-9L) 1234L 1234L
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 2L 48L 15L 48L
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 33L 5211L 100L 100L
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 5L 5L 6L 5L
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 33L 11L 11L 11L
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 5212L 0L 5211L 5211L
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 (-8L) 128L 0L 0L
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 14L 100L 1L 1L
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 101L 1L (-1L) 1L
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 48L 47L 5211L 5211L
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 1235L 16L 35L 35L
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 5L 128L (-1L) 128L
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 14L 128L 14L 14L
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 7L 399L 6L 399L
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 7920L 34L (-5L) (-5L)
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 74L 9L 7920L 7920L
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 17L 6L 130L 6L
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 1L 0L 0L 0L
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 57L (-5L) (-5L) (-5L)
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 128L 1234L 128L 128L
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 5L 7920L 127L 7920L
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 (-5L) 129L 62L 62L
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 15L 57L (-5L) (-5L)
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 61L 52L 1L 52L
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 61L 51L 1L 51L
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 1235L 1235L 1235L 1235L
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 127L 7L 128L 7L
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 0L 6L 128L 128L
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 (-7L) (-9L) 17L 17L
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 (-5L) 0L 0L 0L
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 48L 49L (-100L) (-100L)
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 (-6L) (-7L) (-6L) (-6L)
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 (-5L) 17L (-5L) (-5L)
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 1234L 1233L 129L 129L
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 7L 10L 10L 10L
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 (-10L) 8L 130L 130L
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 128L 50L 128L 128L
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 0L 72L 5L 5L
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 34L (-4L) (-5L) (-5L)
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 51L 131L 50L 50L
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 14L 399L 128L 128L
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 1234L 1234L 6L 6L
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 7919L 0L 14L 0L
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 (-101L) (-7L) 101L 101L
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 127L (-9L) 34L (-9L)
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 (-9L) 7L 5L 5L
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 74L 9L 74L 74L
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 0L 5211L 5211L 5211L
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 (-5L) 56L (-4L) (-4L)
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 9L 34L 9L 9L
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 1233L 57L 130L 130L
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 100L 2L 17L 17L
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 (-11L) 4L 4L 4L
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 7919L 9L 9L 9L
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 1234L 7918L 1234L 1234L
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 2L 2L 2L 2L
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 (-10L) 8L (-10L) (-10L)
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 72L 0L 0L 0L
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 129L 8L 129L 129L
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 101L 5L 56L 5L
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 (-9L) 4L 1234L 1234L
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 9L 9L 9L 9L
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 (-8L) (-9L) (-8L) (-8L)
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 16L 3L 16L 16L
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 17L 0L 0L 0L
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 (-11L) 48L 5211L 5211L
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 0L 8L 8L 8L
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 17L 5L 17L 5L
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 129L (-1L) (-9L) (-9L)
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 (-100L) (-9L) 6L 6L
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 1233L 2L 49L 49L
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 9L 10L 10L 10L
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 17L 6L 129L 6L
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 15L (-4L) (-5L) (-5L)
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 (-101L) 6L 5L 5L
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 1233L (-4L) 5L 5L
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 7919L (-1L) 14L (-1L)
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 50L 3L 14L 14L
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 (-9L) 0L 128L 128L
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 15L 15L 1234L 1234L
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 62L 0L 62L 62L
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 0L 0L 0L 0L
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 (-5L) 3L 3L 3L
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 0L 62L 62L 62L
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 5212L 0L 17L 17L
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 (-5L) 0L (-1L) (-1L)
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 61L 62L 62L 62L
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 129L 0L 0L 0L
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 1L 2L 1L 1L
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 8L 10L (-10L) (-10L)
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 34L 5212L 61L 61L
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 1L 1L 2L 2L
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 61L 60L 63L 60L
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 17L 73L 129L 73L
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 (-9L) 1234L (-9L) (-9L)
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 (-10L) 128L 131L 131L
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 34L 35L 35L 35L
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 1233L (-100L) (-5L) (-5L)
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 34L 35L (-5L) (-5L)
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 1234L 100L 1L 1L
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 10L 9L 9L 9L
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 5212L 17L 0L 0L
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 (-7L) 1L 1L 1L
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 8L 10L 10L 10L
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 127L 7L 127L 7L
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 (-101L) 74L 5L 5L
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 32L 33L 32L 32L
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 18L (-7L) 0L 0L
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 1234L (-7L) 34L 34L
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 62L (-7L) (-6L) (-6L)
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 (-7L) 15L 1L 1L
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 16L 7L 17L 17L
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 73L 72L 72L 72L
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 (-6L) 0L 4L 4L
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 61L 0L 61L 0L
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 10L 52L (-5L) (-5L)
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 61L 60L 61L 60L
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 (-10L) 9L (-11L) (-11L)
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 (-9L) (-9L) (-9L) (-9L)
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 9L 9L 7919L 7919L
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 (-10L) (-11L) 51L 51L
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 9L 8L 8L 8L
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 73L (-6L) (-5L) (-6L)
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 1235L 1233L 5L 5L
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 10L 1234L 1234L 1234L
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 7919L 7919L 7920L 7919L
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 (-9L) 128L 7920L 7920L
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 61L 1234L (-5L) 1234L
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 4L 52L 35L 35L
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 51L (-5L) 1234L 1234L
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 4L (-10L) (-11L) (-11L)
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 (-7L) 15L 0L 0L
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 (-5L) 0L (-5L) (-5L)
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 131L 34L 131L 34L
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 51L 49L 49L 49L
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 54L 39L 7919L 7919L
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 60L 52L 1L 1L
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 34L 35L 34L 34L
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 11L (-8L) (-9L) (-8L)
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 15L (-4L) 5L 5L
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 (-9L) 5L 6L 6L
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 33L 18L 33L 33L
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 (-7L) 17L 7919L 7919L
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 2L 0L 0L 0L
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 127L 100L 100L 100L
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 (-100L) 1L 2L 2L
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 56L 7919L 6L 6L
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 4L 62L 61L 61L
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 74L 5L 73L 73L
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 (-7L) 2L 2L 2L
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 74L 9L 73L 73L
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 399L (-10L) 0L 0L
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 100L 3L 5211L 5211L
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 (-4L) (-6L) (-11L) (-11L)
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 6L 56L 6L 6L
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 (-7L) 400L 8L 8L
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 73L 5212L 73L 5212L
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 35L 399L 2L 2L
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 10L 9L 7920L 7920L
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 (-5L) (-11L) (-5L) (-5L)
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 59L 52L 1L 52L
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 (-7L) 52L 35L 35L
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 6L 18L 3L 3L
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 72L 36L 72L 72L
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 129L 127L 129L 129L
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 39L (-7L) 52L 52L
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 47L 34L 9L 34L
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 2L 0L 9L 0L
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 5L 7L 6L 7L
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 1233L 2L 1233L 1233L
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 131L 130L 10L 130L
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 35L 6L 5L 5L
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 (-3L) 34L 49L 49L
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 (-7L) 8L (-7L) (-7L)
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 (-6L) (-7L) 34L 34L
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 18L 132L 50L 50L
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 5L (-1L) 5L (-1L)
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 1234L 16L 129L 129L
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 5212L 17L 51L 51L
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 129L (-9L) 7919L 7919L
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 (-4L) (-11L) (-11L) (-11L)
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 39L 9L 10L 10L
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 63L (-5L) 63L 63L
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 (-7L) 1234L 1234L 1234L
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 18L 399L (-5L) (-5L)
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 7919L 7919L 33L 7919L
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 35L (-6L) 129L 129L
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 34L (-5L) 34L 34L
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 63L 35L 399L 399L
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 8L 9L 8L 8L
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 (-4L) 11L (-6L) (-6L)
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 (-4L) (-10L) 1234L 1234L
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 129L 7918L (-6L) (-6L)
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 4L 49L 48L 48L
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 (-4L) (-4L) (-4L) (-4L)
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 129L 129L (-9L) (-9L)
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 128L 399L 128L 128L
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 48L 63L 8L 8L
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 35L 128L 49L 49L
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 100L 74L 5211L 5211L
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 (-5L) 10L (-5L) (-5L)
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 34L 131L 1234L 1234L
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 1234L (-9L) (-9L) (-9L)
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 (-6L) (-6L) (-6L) (-6L)
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 4L 34L 3L 3L
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 5212L 36L (-9L) (-9L)
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 128L 34L 4L 4L
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 73L 73L (-10L) 73L
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 7L 10L 8L 10L
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 1233L 14L 1233L 1233L
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 132L 131L 34L 34L
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 0L 1L 0L 0L
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 51L 73L 61L 61L
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 399L (-9L) 17L 17L
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 8L 129L 8L 8L
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 129L (-6L) (-6L) (-6L)
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 132L 128L 128L 128L
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 9L 10L (-10L) (-10L)
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 132L 1L (-2L) (-2L)
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 (-9L) 14L 5L 5L
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 17L (-7L) 49L (-7L)
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 9L 74L 9L 9L
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 131L 57L 1233L 57L
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 52L (-1L) 5211L 5211L
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 7919L 55L 6L 55L
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 61L 62L 1L 62L
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 55L 56L 6L 6L
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 33L (-5L) 130L 130L
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 61L 61L 61L 61L
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 9L (-100L) 11L 11L
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 (-10L) 10L 10L 10L
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 49L 4L 1233L 1233L
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 11L (-9L) 2L (-9L)
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 61L (-2L) 1L (-2L)
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 100L 4L 34L 34L
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 131L 131L 131L 131L
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 3L 7919L 3L 7919L
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 101L 1234L 1234L 1234L
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 (-11L) 10L 10L 10L
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 10L 34L 2L 2L
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 0L 5L 4L 4L
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 (-6L) 5L 5L 5L
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 34L 52L (-10L) (-10L)
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 (-5L) 34L 34L 34L
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 9L 8L 1235L 1235L
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 1232L 100L 1232L 1232L
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 4L 49L 49L 49L
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 61L (-4L) 9L (-4L)
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 (-11L) 400L 5L 5L
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 16L 16L 5L 5L
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 131L 1232L 1233L 1232L
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 (-8L) 16L (-8L) (-8L)
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 132L (-9L) 33L 33L
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 130L 131L 132L 132L
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 9L 49L 49L 49L
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 (-10L) (-11L) 10L 10L
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 33L 128L 49L 49L
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 (-7L) 51L 35L 35L
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 1234L 132L 131L 131L
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 48L 10L (-6L) (-6L)
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 1233L 5L 1233L 1233L
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 (-7L) 3L 6L 6L
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 (-5L) 12L 17L 17L
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 4L 0L 4L 4L
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 34L 0L 4L 4L
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 72L 0L 15L 15L
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 34L 1L 34L 34L
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 34L 0L 50L 50L
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 2L 0L 399L 0L
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 7919L 7919L 35L 7919L
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 6L 101L 56L 56L
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 73L 1L 1L 1L
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 0L 6L 1L 1L
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 102L 6L 101L 101L
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 60L (-100L) 50L 50L
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 7919L 7920L 35L 7920L
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 3L 50L 2L 50L
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 56L 129L 129L 129L
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 73L 0L 33L 0L
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 6L 3L 5L 5L
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 17L 72L 56L 72L
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 (-10L) 3L 4L 4L
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 1L 399L 0L 0L
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 (-1L) 15L 73L 73L
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 17L 15L 17L 15L
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 399L 2L (-100L) (-100L)
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 3L 60L 2L 60L
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 35L 0L 10L 10L
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 33L 5212L 33L 33L
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 56L 7920L 35L 35L
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 4L 0L 34L 34L
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 34L (-1L) 50L 50L
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 34L (-1L) 0L 0L
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 61L 4L (-1L) 4L
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 3L 60L 61L 60L
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 399L (-100L) 2L 2L
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 0L 35L 0L 0L
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 3L 2L 60L 2L
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 73L 73L 1L 73L
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 (-1L) 50L (-1L) (-1L)
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 50L 34L (-1L) (-1L)
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 0L 10L 10L 10L
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 2L 101L 56L 101L
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 (-10L) 34L 56L 56L
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 60L (-100L) (-10L) (-10L)
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 35L 16L 34L 34L
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 61L 50L 61L 50L
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 101L 0L 101L 0L
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 17L 16L 15L 16L
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 51L 34L 50L 50L
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 7919L (-100L) (-100L) (-100L)
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 35L 15L 15L 15L
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 101L 399L 129L 399L
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 34L 3L 0L 0L
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 0L 34L 0L 0L
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 14L 2L 15L 15L
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 1234L 10L 1234L 1234L
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 15L (-100L) 50L 50L
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 34L 15L 17L 17L
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 7919L 7920L 7919L 7920L
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 56L 129L 128L 128L
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 7919L 399L 7919L 399L
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 7919L (-100L) 128L (-100L)
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 (-1L) 34L (-1L) (-1L)
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 61L 1234L 7918L 1234L
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 3L 2L 1234L 2L
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 73L 15L 73L 15L
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 4L 2L 60L 60L
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 7919L 7919L 7919L 7919L
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 100L 56L 101L 101L
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 7919L (-100L) 50L (-100L)
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 35L 33L 35L 35L
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 1234L (-100L) 1234L 1234L
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 56L 56L 56L 56L
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 6L 4L 34L 34L
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 17L 56L 56L 56L
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 7920L 33L 5212L 5212L
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 399L 399L 399L 399L
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 6L 7L 10L 10L
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 56L 128L 128L 128L
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 0L (-1L) 0L 0L
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 0L (-100L) 128L 128L
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 50L 61L 50L 50L
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 2L 1L 2L 1L
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 34L 0L 5212L 5212L
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 73L 0L 16L 0L
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 6L 16L 7L 7L
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 129L 56L 399L 399L
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 7918L 61L 61L 61L
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 2L 0L 1L 0L
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 50L (-10L) 50L 50L
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 16L (-100L) 129L 129L
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 0L 399L 0L 0L
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 72L 5L 15L 15L
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 (-5L) 2L 1234L 1234L
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 71L 72L 7L 72L
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 1234L 34L 1234L 1234L
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 56L 34L 51L 51L
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 0L 0L 1L 1L
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 6L 4L 33L 33L
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 73L 129L 130L 129L
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 51L (-100L) 51L 51L
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 101L (-10L) 6L (-10L)
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 101L 17L (-1L) 17L
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 0L (-101L) 399L 399L
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 (-4L) 14L 71L 71L
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 34L (-1L) 33L 33L
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 73L 101L 33L 101L
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 7919L 73L 34L 73L
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 (-1L) (-1L) (-1L) (-1L)
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 2L 101L (-101L) 101L
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 33L 4L 60L 60L
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 101L 399L (-1L) 399L
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 17L (-5L) 17L (-5L)
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 399L (-1L) 101L 101L
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 72L 15L 15L 15L
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 101L 399L 7L 399L
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 3L 1235L 1234L 1235L
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 0L 5212L 5212L 5212L
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 4L 0L 10L 10L
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 7917L 1234L 7918L 7918L
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 34L 14L 33L 33L
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 35L 0L 399L 399L
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 2L 56L (-101L) 56L
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 102L 128L 128L 128L
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 15L (-1L) 399L 399L
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 73L 16L 15L 16L
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 (-100L) 0L 129L 129L
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 35L 399L 6L 6L
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 17L 34L 101L 34L
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 2L 1234L (-5L) 1234L
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 1L 0L 1L 1L
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 4L 33L 0L 0L
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 101L 34L 6L 34L
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 56L (-10L) 56L 56L
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 1235L 56L 56L 56L
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 73L (-10L) 130L (-10L)
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 0L 101L 0L 0L
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 4L 5L 11L 11L
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 (-100L) (-100L) (-100L) (-100L)
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 34L 33L 6L 6L
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 4L 61L 61L 61L
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 73L 73L 73L 73L
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 15L (-1L) 15L 15L
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 (-101L) 0L 0L 0L
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 (-1L) 15L 15L 15L
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 72L 7L 0L 0L
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 1234L 56L 51L 51L
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 35L 33L 34L 34L
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 1235L 50L 5212L 5212L
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 0L 50L 50L 50L
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 2L 1L 100L 1L
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 2L 73L (-101L) 73L
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 1L 6L 10L 10L
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 0L 10L 5L 5L
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 5L 15L 15L 15L
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 16L (-101L) 129L 129L
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 (-1L) (-1L) 61L 61L
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 3L 60L 3L 60L
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 102L 102L 0L 0L
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 399L 0L 399L 399L
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 34L (-1L) 5212L 5212L
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 6L 15L 15L 15L
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 (-1L) (-1L) 0L 0L
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 7917L 1234L 1234L 1234L
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 1233L (-100L) 1234L 1234L
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 72L 7L 7L 7L
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 2L 72L (-101L) 72L
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 1L 1L 1L 1L
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 17L 72L (-100L) 72L
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 50L 1L 2L 2L
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 101L (-1L) 0L (-1L)
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 51L 34L (-1L) (-1L)
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 17L (-100L) 17L (-100L)
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 2L (-10L) 2L (-10L)
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 7920L 9L 5L 5L
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 1234L (-2L) 50L 50L
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 (-10L) 3L 5L 5L
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 (-4L) 1235L 2L 2L
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 15L (-2L) (-1L) (-1L)
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 72L (-1L) 50L 50L
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 (-1L) 60L (-1L) (-1L)
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 0L 1L 1L 1L
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 74L (-10L) 130L 130L
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 32L 32L 32L 32L
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 102L 10L 0L 0L
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 (-4L) 57L 56L 56L
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 34L 33L 50L 50L
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 60L 61L 61L 61L
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 35L (-100L) 10L 10L
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 6L 7L 16L 16L
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 1235L 2L (-1L) (-1L)
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 (-11L) 3L 4L 4L
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 7L 0L 0L 0L
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 1L 399L 33L 33L
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 34L 2L 1L 1L
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 10L 0L 0L 0L
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 4L (-10L) 34L 34L
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 3L 3L 4L 3L
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 56L 34L (-2L) (-2L)
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 74L 129L 128L 128L
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 74L 7L 0L 0L
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 73L 15L 15L 15L
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 35L 130L (-100L) (-100L)
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 7920L 7920L 7919L 7919L
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 100L (-10L) 6L 6L
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 2L 56L 7L 56L
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 (-1L) 33L 33L 33L
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 17L 73L 7L 73L
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 15L 4L 50L 50L
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 0L (-2L) 0L 0L
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 128L 1L 1L 1L
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 128L (-100L) 10L 10L
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 7L 6L 7L 6L
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 100L (-1L) 11L 11L
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 7920L 33L 0L 0L
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 102L (-1L) (-1L) (-1L)
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 0L 5211L 5212L 5212L
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 9L 35L 0L 0L
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 399L 56L (-100L) (-100L)
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 101L 130L 0L 130L
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 (-10L) (-10L) (-10L) (-10L)
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 6L 15L 5211L 5211L
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 102L 103L 10L 10L
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 7919L 34L 34L 34L
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 128L (-4L) 128L 128L
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 (-1L) 15L 0L 0L
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 34L 5L 4L 4L
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 71L 74L 6L 74L
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 61L 128L 1233L 128L
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 (-1L) 100L 15L 15L
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 33L 0L 5212L 5212L
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 35L 3L 34L 34L
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 5212L 1235L 2L 2L
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 101L 5212L 33L 5212L
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 34L 16L 17L 17L
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 (-5L) (-4L) 14L 14L
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 (-100L) 73L 51L 51L
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 129L 0L (-1L) (-1L)
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 33L 60L 35L 35L
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 5212L (-2L) 5211L 5211L
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 0L 15L 15L 15L
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 0L 35L (-101L) (-101L)
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 128L 62L 1233L 1233L
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 128L 56L 399L 399L
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 61L 7918L 7918L 7918L
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 129L 102L 127L 127L
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 34L 16L 18L 18L
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 128L (-100L) 128L 128L
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 2L 2L 1L 2L
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 400L 2L 0L 0L
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 (-1L) 51L 50L 50L
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 9L (-1L) 399L 399L
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 (-10L) 4L (-10L) (-10L)
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 (-2L) (-1L) (-1L) (-1L)
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 399L 4L 56L 56L
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 0L 0L 72L 72L
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 7920L 5212L 7920L 7920L
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 (-4L) 32L 32L 32L
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 60L 4L 0L 0L
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 (-100L) 1L 129L 129L
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 2L (-10L) 127L (-10L)
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 73L 7L 0L 7L
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 1L 2L 3L 3L
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 3L 2L 2L 2L
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 (-101L) 0L 18L 18L
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 (-101L) 19L 18L 18L
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 399L 128L 4L 4L
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 99L (-1L) (-1L) (-1L)
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 35L 74L 74L 74L
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 56L 400L 35L 35L
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 1L 2L 1234L 1234L
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 3L 17L 4L 17L
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 2L 1L 1234L 1L
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 128L 399L 399L 399L
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 56L 128L 56L 56L
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 99L (-10L) (-10L) (-10L)
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 17L 399L 399L 399L
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 102L 103L 61L 61L
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 1L 34L 51L 51L
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 0L 1L 2L 2L
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 48L 34L 1233L 1233L
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 73L 101L 6L 101L
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 14L 6L 7L 7L
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 (-2L) 7917L 4L 4L
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 (-99L) 103L 129L 129L
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 101L 5L 15L 5L
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 5212L 34L 51L 51L
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 5212L 33L 130L 130L
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 71L 15L 15L 15L
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 71L 74L (-11L) 74L
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 0L 5212L 399L 399L
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 102L 73L 0L 0L
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 34L 14L 7917L 7917L
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 (-1L) 99L 15L 15L
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 1233L 1L 1L 1L
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 1L 100L 100L 100L
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 129L 15L 14L 14L
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 102L 129L 102L 102L
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 3L 50L 4L 50L
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 399L 62L 2L 2L
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 5211L 4L 5L 5L
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 72L 71L 7L 7L
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 6L (-1L) 18L 18L
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 0L 7L 0L 0L
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 399L (-100L) 399L 399L
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 3L 61L 7918L 61L
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 48L 130L 5210L 5210L
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 61L 50L 60L 50L
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 60L (-100L) (-100L) (-100L)
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 57L 2L 3L 3L
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 73L 0L 131L 0L
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 102L (-1L) 1234L 1234L
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 103L 34L 129L 34L
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 (-5L) 128L (-5L) (-5L)
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 15L 15L 4L 4L
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 3L 5L 6L 5L
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 128L 56L 128L 128L
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 35L 17L 16L 16L
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 51L 56L 56L 56L
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 (-99L) (-99L) 60L 60L
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 48L 1L 100L 100L
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 7921L 7920L 7919L 7919L
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 7919L 4L 10L 4L
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 3L 17L 103L 17L
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 1234L 2L 1L 1L
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 50L 4L 50L 50L
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 131L 0L 6L 0L
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 5L 0L 4L 0L
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 63L 62L 50L 50L
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 5212L 56L 7920L 7920L
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 (-10L) 34L (-10L) (-10L)
    printfn "ok 949 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 950 60L 60L (-100L) (-100L)
    printfn "ok 950 HEP_OK_TOKEN"
    check 951 5L 35L 16L 35L
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 15L (-1L) 17L 17L
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 34L 1235L 3L 3L
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 11L 5211L (-2L) 5211L
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 400L (-1L) 100L 100L
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 100L 11L 11L 11L
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 50L 399L 399L 399L
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 5211L 5212L 33L 33L
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 5L 60L 5L 60L
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 34L 399L 399L 399L
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 129L 102L 128L 128L
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 (-1L) 100L (-1L) (-1L)
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 60L (-4L) 60L 60L
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 60L 62L 61L 61L
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 131L 131L 0L 131L
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 (-100L) (-1L) 16L 16L
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 101L 0L 0L 0L
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 7920L (-99L) 7920L 7920L
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 1235L 52L 5212L 5212L
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 (-4L) 14L 13L 13L
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 5212L 6L 5211L 5211L
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 1235L 56L 1235L 1235L
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 34L 16L 20L 20L
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 50L 9L 9L 9L
    printfn "ok 974 HEP_OK_TOKEN"
    check 975 72L 1235L 50L 50L
    printfn "ok 975 HEP_OK_TOKEN"
    check 976 15L 6L 0L 0L
    printfn "ok 976 HEP_OK_TOKEN"
    check 977 9L 35L (-1L) (-1L)
    printfn "ok 977 HEP_OK_TOKEN"
    check 978 0L 2L 1L 1L
    printfn "ok 978 HEP_OK_TOKEN"
    check 979 15L 7917L 7917L 7917L
    printfn "ok 979 HEP_OK_TOKEN"
    check 980 1234L 1233L 1234L 1234L
    printfn "ok 980 HEP_OK_TOKEN"
    check 981 57L 15L 32L 32L
    printfn "ok 981 HEP_OK_TOKEN"
    check 982 17L 17L 16L 17L
    printfn "ok 982 HEP_OK_TOKEN"
    check 983 15L 14L 399L 399L
    printfn "ok 983 HEP_OK_TOKEN"
    check 984 129L 129L 56L 56L
    printfn "ok 984 HEP_OK_TOKEN"
    check 985 61L 127L 1233L 127L
    printfn "ok 985 HEP_OK_TOKEN"
    check 986 7919L 7918L 7919L 7918L
    printfn "ok 986 HEP_OK_TOKEN"
    check 987 129L 10L 10L 10L
    printfn "ok 987 HEP_OK_TOKEN"
    check 988 33L 33L 34L 34L
    printfn "ok 988 HEP_OK_TOKEN"
    check 989 7L 72L 7919L 72L
    printfn "ok 989 HEP_OK_TOKEN"
    check 990 57L (-10L) 6L 6L
    printfn "ok 990 HEP_OK_TOKEN"
    check 991 (-10L) (-4L) (-11L) (-11L)
    printfn "ok 991 HEP_OK_TOKEN"
    check 992 103L (-1L) 15L (-1L)
    printfn "ok 992 HEP_OK_TOKEN"
    check 993 1234L 50L 1234L 1234L
    printfn "ok 993 HEP_OK_TOKEN"
    check 994 101L 101L 6L 101L
    printfn "ok 994 HEP_OK_TOKEN"
    check 995 0L 2L 2L 2L
    printfn "ok 995 HEP_OK_TOKEN"
    check 996 0L 2L 1234L 1234L
    printfn "ok 996 HEP_OK_TOKEN"
    check 997 2L 6L 1L 6L
    printfn "ok 997 HEP_OK_TOKEN"
    check 998 74L 73L 6L 6L
    printfn "ok 998 HEP_OK_TOKEN"
    check 999 (-99L) 0L 129L 129L
    printfn "ok 999 HEP_OK_TOKEN"
    ()

let chunk0020 () =
    check 1000 18L 16L 17L 17L
    printfn "ok 1000 HEP_OK_TOKEN"
    check 1001 73L 73L 5L 73L
    printfn "ok 1001 HEP_OK_TOKEN"
    check 1002 32L 34L 32L 32L
    printfn "ok 1002 HEP_OK_TOKEN"
    check 1003 34L 51L 51L 51L
    printfn "ok 1003 HEP_OK_TOKEN"
    check 1004 399L 5L 128L 128L
    printfn "ok 1004 HEP_OK_TOKEN"
    check 1005 71L 5212L 6L 5212L
    printfn "ok 1005 HEP_OK_TOKEN"
    check 1006 127L 129L 129L 129L
    printfn "ok 1006 HEP_OK_TOKEN"
    check 1007 34L 131L (-1L) (-1L)
    printfn "ok 1007 HEP_OK_TOKEN"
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
