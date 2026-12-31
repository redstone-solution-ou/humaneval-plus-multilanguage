module Test

open System
open Solution

let check (c: int) (num: bigint) (expected: int64 * int64) : unit =
    let result = evenOddCount num

    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected

let chunk0000 () =
    check 0 (7I) (0L, 1L)
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 ((-78I)) (1L, 1L)
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 (3452I) (2L, 2L)
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 (346211I) (3L, 3L)
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 ((-345821I)) (3L, 3L)
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 ((-2I)) (1L, 0L)
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 ((-45347I)) (2L, 3L)
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 (0I) (1L, 0L)
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 (2368I) (3L, 1L)
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 ((-111I)) (0L, 3L)
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 ((-2468031I)) (5L, 2L)
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 (1010101I) (3L, 4L)
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 ((-123456789I)) (4L, 5L)
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 ((-590I)) (1L, 2L)
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 (125890I) (3L, 3L)
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 (444444444I) (9L, 0L)
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 ((-1111111I)) (0L, 7L)
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 ((-222222222I)) (9L, 0L)
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 ((-591I)) (0L, 3L)
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 (444444443I) (8L, 1L)
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 (444444445I) (8L, 1L)
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 ((-222222221I)) (8L, 1L)
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 ((-1111110I)) (1L, 6L)
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 ((-592I)) (1L, 2L)
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 ((-222222224I)) (9L, 0L)
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 ((-222222223I)) (8L, 1L)
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 ((-7I)) (0L, 1L)
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 (2369I) (2L, 2L)
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 ((-2468032I)) (6L, 1L)
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 ((-112I)) (1L, 2L)
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 (125889I) (3L, 3L)
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 ((-589I)) (1L, 2L)
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 ((-588I)) (2L, 1L)
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 ((-123456790I)) (4L, 5L)
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 ((-593I)) (0L, 3L)
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 ((-2468033I)) (5L, 2L)
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 ((-222222225I)) (8L, 1L)
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 ((-222222226I)) (9L, 0L)
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 (2367I) (2L, 2L)
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 ((-110I)) (1L, 2L)
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 ((-113I)) (0L, 3L)
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 (444444442I) (9L, 0L)
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 (1010100I) (4L, 3L)
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 ((-114I)) (1L, 2L)
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 ((-67I)) (1L, 1L)
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 ((-586I)) (2L, 1L)
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 ((-1111112I)) (1L, 6L)
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 (1010099I) (3L, 4L)
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 (1010098I) (4L, 3L)
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 ((-222222227I)) (8L, 1L)
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 ((-2468034I)) (6L, 1L)
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 ((-123456791I)) (3L, 6L)
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 (2366I) (3L, 1L)
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 ((-9I)) (0L, 1L)
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 ((-123456792I)) (4L, 5L)
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 ((-587I)) (1L, 2L)
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 ((-1111113I)) (0L, 7L)
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 ((-2468035I)) (5L, 2L)
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 (444444446I) (9L, 0L)
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 (11I) (0L, 2L)
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 ((-222222220I)) (9L, 0L)
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 (444444447I) (8L, 1L)
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 ((-109I)) (1L, 2L)
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 ((-6I)) (1L, 0L)
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 ((-585I)) (1L, 2L)
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 (125891I) (2L, 4L)
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 ((-93I)) (0L, 2L)
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 ((-10I)) (1L, 1L)
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 (12I) (1L, 1L)
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 (125888I) (4L, 2L)
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 ((-115I)) (0L, 3L)
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 (125892I) (3L, 3L)
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 (13I) (0L, 2L)
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 ((-48I)) (2L, 0L)
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 (37I) (0L, 2L)
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 ((-97I)) (0L, 2L)
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 ((-94I)) (1L, 1L)
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 ((-92I)) (1L, 1L)
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 ((-98I)) (1L, 1L)
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 ((-11I)) (0L, 2L)
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 ((-1I)) (0L, 1L)
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 (36I) (1L, 1L)
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 (2370I) (2L, 2L)
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 (14I) (1L, 1L)
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 ((-1111109I)) (1L, 6L)
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 (15I) (0L, 2L)
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 ((-222222228I)) (9L, 0L)
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 ((-123456793I)) (3L, 6L)
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 (34I) (1L, 1L)
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 ((-16I)) (1L, 1L)
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 (35I) (0L, 2L)
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 (10I) (1L, 1L)
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 ((-68I)) (2L, 0L)
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 (444444441I) (8L, 1L)
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 ((-1111114I)) (1L, 6L)
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 ((-69I)) (1L, 1L)
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 ((-222222229I)) (8L, 1L)
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 (444444440I) (9L, 0L)
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 ((-15I)) (0L, 2L)
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 (444444439I) (7L, 2L)
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 (33I) (0L, 2L)
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 ((-5I)) (0L, 1L)
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 ((-2468036I)) (6L, 1L)
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 ((-1111115I)) (0L, 7L)
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 ((-53I)) (0L, 2L)
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 ((-358947934856I)) (5L, 7L)
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 (54837398243239I) (6L, 8L)
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 ((-78653034582I)) (6L, 5L)
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 ((-1021021021021021021021021021021021021021021021021I)) (32L, 17L)
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 ((-923456789I)) (4L, 5L)
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 (9876543210I) (5L, 5L)
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 (246813579I) (4L, 5L)
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 ((-1234567890987654321I)) (9L, 10L)
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 (11111I) (0L, 5L)
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 ((-2222I)) (4L, 0L)
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 (54837398243240I) (8L, 6L)
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 ((-923456790I)) (4L, 5L)
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 (11112I) (1L, 4L)
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 ((-358947934857I)) (4L, 8L)
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 ((-1234567890987654320I)) (10L, 9L)
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 ((-923456792I)) (4L, 5L)
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 ((-2221I)) (3L, 1L)
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 ((-1021021021021021021021021021021021021021021021020I)) (33L, 16L)
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 ((-2219I)) (2L, 2L)
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 (54837398243238I) (7L, 7L)
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 ((-70I)) (1L, 1L)
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 ((-71I)) (0L, 2L)
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 (11110I) (1L, 4L)
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 ((-2223I)) (3L, 1L)
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 ((-1021021021021021021021021021021021021021021021019I)) (31L, 18L)
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 ((-18I)) (1L, 1L)
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 ((-358947934858I)) (5L, 7L)
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 ((-2220I)) (4L, 0L)
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 ((-1021021021021021021021021021021021021021021021018I)) (32L, 17L)
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 ((-923456788I)) (5L, 4L)
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 (3I) (0L, 1L)
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 ((-1234567890987654322I)) (10L, 9L)
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 ((-17I)) (0L, 2L)
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 ((-78653034583I)) (5L, 6L)
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 (54837398243241I) (7L, 7L)
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 (246813578I) (5L, 4L)
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 ((-1021021021021021021021021021021021021021021021022I)) (33L, 16L)
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 ((-85I)) (1L, 1L)
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 ((-923456793I)) (3L, 6L)
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 ((-78653034584I)) (6L, 5L)
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 (11109I) (1L, 4L)
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 ((-8I)) (1L, 0L)
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 ((-59I)) (0L, 2L)
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 ((-19I)) (0L, 2L)
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 ((-66I)) (2L, 0L)
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 ((-923456794I)) (4L, 5L)
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 ((-923456787I)) (4L, 5L)
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 ((-58I)) (1L, 1L)
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 ((-923456785I)) (4L, 5L)
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 ((-2218I)) (3L, 1L)
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 (9876543211I) (4L, 6L)
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 ((-80I)) (2L, 0L)
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 (46I) (2L, 0L)
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 ((-358947934855I)) (4L, 8L)
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 ((-60I)) (2L, 0L)
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 ((-81I)) (1L, 1L)
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 (4I) (1L, 0L)
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 ((-1234567890987654323I)) (9L, 10L)
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 (246813577I) (4L, 5L)
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 ((-12I)) (1L, 1L)
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 ((-923456786I)) (5L, 4L)
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 ((-1021021021021021021021021021021021021021021021017I)) (31L, 18L)
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 ((-358947934854I)) (5L, 7L)
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 (11107I) (1L, 4L)
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 (19I) (0L, 2L)
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 (5I) (0L, 1L)
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 (9876543212I) (5L, 5L)
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 ((-1021021021021021021021021021021021021021021021016I)) (32L, 17L)
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 (54837398243242I) (8L, 6L)
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 ((-61I)) (1L, 1L)
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 ((-14I)) (1L, 1L)
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 (18I) (1L, 1L)
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 ((-1021021021021021021021021021021021021021021021015I)) (31L, 18L)
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 (11106I) (2L, 3L)
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 ((-13I)) (0L, 2L)
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 (20I) (2L, 0L)
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 ((-56I)) (1L, 1L)
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 ((-923456795I)) (3L, 6L)
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 (11108I) (2L, 3L)
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 ((-1021021021021021021021021021021021021021021021023I)) (32L, 17L)
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 (17I) (0L, 2L)
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 (2I) (1L, 0L)
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 ((-923456784I)) (5L, 4L)
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 ((-65I)) (1L, 1L)
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 (1I) (0L, 1L)
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 (54837398243243I) (7L, 7L)
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 (89I) (1L, 1L)
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 ((-64I)) (2L, 0L)
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 ((-82I)) (2L, 0L)
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 ((-63I)) (1L, 1L)
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 (64I) (2L, 0L)
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 (11105I) (1L, 4L)
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 (90I) (1L, 1L)
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 ((-358947934859I)) (4L, 8L)
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 (99I) (0L, 2L)
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 (65I) (1L, 1L)
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 (11104I) (2L, 3L)
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 (11113I) (0L, 5L)
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 ((-83I)) (1L, 1L)
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 (6I) (1L, 0L)
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 ((-62I)) (2L, 0L)
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 (9876543213I) (4L, 6L)
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 (53I) (0L, 2L)
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 ((-84I)) (2L, 0L)
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 ((-2224I)) (4L, 0L)
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 (66I) (2L, 0L)
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 (11103I) (1L, 4L)
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 ((-358947934853I)) (4L, 8L)
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 ((-86I)) (2L, 0L)
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 (67I) (1L, 1L)
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 ((-35I)) (0L, 2L)
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 ((-1021021021021021021021021021021021021021021021013I)) (31L, 18L)
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 ((-2217I)) (2L, 2L)
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 ((-2216I)) (3L, 1L)
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 (9876543215I) (4L, 6L)
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 ((-923456783I)) (4L, 5L)
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 ((-3I)) (0L, 1L)
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 ((-57I)) (0L, 2L)
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 ((-77777777777777777777I)) (0L, 20L)
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 (22222222222I) (11L, 0L)
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 ((-33I)) (0L, 2L)
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 (13579I) (0L, 5L)
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 ((-2468I)) (4L, 0L)
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 (2147483647I) (6L, 4L)
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 (11111111111111111111I) (0L, 20L)
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 ((-11111111111111111111I)) (0L, 20L)
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 ((-2147483648I)) (7L, 3L)
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 (9876543209I) (5L, 5L)
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 (9876543208I) (6L, 4L)
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 (246813580I) (6L, 3L)
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 (246813581I) (5L, 4L)
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 ((-1234567890987654319I)) (8L, 11L)
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 (16I) (1L, 1L)
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 (78I) (1L, 1L)
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 (77I) (0L, 2L)
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 (76I) (1L, 1L)
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 ((-78653034581I)) (5L, 6L)
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 ((-1234567890987654318I)) (9L, 10L)
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 (75I) (0L, 2L)
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 ((-2225I)) (3L, 1L)
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 (58I) (1L, 1L)
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 ((-78653034585I)) (5L, 6L)
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 (246813576I) (5L, 4L)
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 (39I) (0L, 2L)
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 (246813583I) (5L, 4L)
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 ((-1234567890987654324I)) (10L, 9L)
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 (38I) (1L, 1L)
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 (48I) (2L, 0L)
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 ((-21I)) (1L, 1L)
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 (40I) (2L, 0L)
    printfn "ok 254 HEP_OK_TOKEN"
    ()

[<EntryPoint>]
let main _ =
    chunk0000 ()
    chunk0001 ()
    chunk0002 ()
    chunk0003 ()
    chunk0004 ()
    chunk0005 ()
    printfn "OK"
    0
