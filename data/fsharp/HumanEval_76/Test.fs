module Test

open System
open Solution

let check (c: int) (x: bigint) (n: bigint) (expected: bool) : unit =
    let result = isSimplePower x n
    if result <> expected then
        failwithf "case %d: got %b, expected %b" c result expected

let chunk0000 () =
    check 0 (16I) (2I) true
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 (143214I) (16I) false
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 (4I) (2I) true
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 (9I) (3I) true
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 (16I) (4I) true
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 (24I) (2I) false
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 (128I) (4I) false
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 (12I) (6I) false
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 (1I) (1I) true
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 (1I) (12I) true
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 (25I) (5I) true
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 (81I) (3I) true
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 (64I) (4I) true
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 (36I) (6I) true
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 (10I) (2I) false
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 (20I) (5I) false
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 (15I) (3I) false
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 (35I) (5I) false
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 (49I) (7I) true
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 (125I) (5I) true
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 (5I) (5I) true
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 (23I) (5I) false
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 (25I) (23I) false
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 (23I) (2I) false
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 (21I) (2I) false
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 (6I) (5I) false
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 (6I) (7I) false
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 (81I) (6I) false
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 (64I) (6I) false
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 (2I) (2I) true
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 (2I) (5I) false
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 (23I) (23I) true
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 (25I) (6I) false
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 (82I) (3I) false
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 (82I) (7I) false
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 (81I) (81I) true
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 (10I) (3I) false
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 (36I) (5I) false
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 (15I) (23I) false
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 (7I) (15I) false
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 (82I) (2I) false
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 (10I) (81I) false
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 (49I) (8I) false
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 (81I) (7I) false
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 (21I) (35I) false
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 (20I) (23I) false
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 (81I) (25I) false
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 (35I) (35I) true
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 (81I) (5I) false
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 (83I) (4I) false
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 (64I) (21I) false
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 (23I) (81I) false
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 (64I) (64I) true
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 (49I) (82I) false
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 (8I) (6I) false
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 (4I) (5I) false
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 (125I) (2I) false
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 (82I) (1I) false
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 (8I) (64I) false
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 (11I) (23I) false
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 (49I) (4I) false
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 (11I) (7I) false
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 (125I) (6I) false
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 (24I) (25I) false
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 (64I) (5I) false
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 (5I) (4I) false
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 (20I) (19I) false
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 (15I) (15I) true
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 (82I) (5I) false
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 (4I) (4I) true
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 (11I) (11I) true
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 (25I) (25I) true
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 (24I) (10I) false
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 (3I) (10I) false
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 (23I) (15I) false
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 (82I) (82I) true
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 (11I) (10I) false
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 (80I) (81I) false
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 (3I) (2I) false
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 (36I) (36I) true
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 (8I) (5I) false
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 (5I) (6I) false
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 (35I) (49I) false
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 (6I) (6I) true
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 (19I) (5I) false
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 (8I) (49I) false
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 (49I) (49I) true
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 (37I) (6I) false
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 (3I) (4I) false
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 (65I) (64I) false
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 (6I) (81I) false
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 (37I) (15I) false
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 (65I) (5I) false
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 (10I) (11I) false
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 (82I) (65I) false
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 (82I) (23I) false
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 (24I) (23I) false
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 (66I) (65I) false
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 (10I) (10I) true
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 (7I) (11I) false
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 (7I) (25I) false
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 (4I) (24I) false
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 (49I) (3I) false
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 (84I) (84I) true
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 (2187I) (3I) true
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 (8192I) (4I) false
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 (16777216I) (4I) true
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 (1099511627776I) (2I) true
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 (4722366482869645213696I) (6I) false
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 (27I) (3I) true
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 (243I) (3I) true
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 (245I) (5I) false
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 (65536I) (2I) true
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 (245I) (27I) false
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 (2188I) (3I) false
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 (4722366482869645213696I) (4722366482869645213696I) true
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 (245I) (245I) true
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 (2188I) (2189I) false
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 (4I) (3I) false
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 (2189I) (2189I) true
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 (4I) (65536I) false
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 (243I) (2I) false
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 (65537I) (65536I) false
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 (2189I) (2188I) false
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 (2I) (6I) false
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 (2187I) (2189I) false
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 (245I) (244I) false
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 (81I) (2188I) false
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 (16777216I) (16777217I) false
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 (5I) (27I) false
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 (243I) (6I) false
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 (82I) (245I) false
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 (3I) (3I) true
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 (4I) (16777217I) false
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 (245I) (16777217I) false
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 (2188I) (2188I) true
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 (81I) (16777217I) false
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 (243I) (4I) false
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 (245I) (2188I) false
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 (242I) (16777216I) false
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 (3I) (65537I) false
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 (2188I) (16777216I) false
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 (246I) (5I) false
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 (242I) (1099511627776I) false
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 (240I) (240I) true
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 (1099511627776I) (2187I) false
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 (2188I) (2I) false
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 (3I) (65536I) false
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 (243I) (16777217I) false
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 (16777217I) (81I) false
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 (242I) (242I) true
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 (6I) (4722366482869645213696I) false
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 (16777217I) (16777216I) false
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 (243I) (243I) true
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 (26I) (27I) false
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 (4722366482869645213696I) (1099511627776I) false
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 (4722366482869645213695I) (4722366482869645213696I) false
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 (245I) (16777216I) false
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 (2I) (81I) false
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 (4722366482869645213695I) (4I) false
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 (4I) (2187I) false
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 (65536I) (65536I) true
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 (4I) (16777216I) false
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 (82I) (246I) false
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 (16777217I) (16777217I) true
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 (3I) (5I) false
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 (65537I) (5I) false
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 (27I) (246I) false
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 (2188I) (16777217I) false
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 (82I) (4722366482869645213696I) false
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 (4722366482869645213696I) (1099511627777I) false
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 (4722366482869645213695I) (4722366482869645213695I) true
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 (2187I) (244I) false
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 (65537I) (245I) false
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 (16777216I) (16777216I) true
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 (4722366482869645213695I) (4722366482869645213697I) false
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 (65536I) (65537I) false
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 (4722366482869645213696I) (4722366482869645213695I) false
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 (243I) (242I) false
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 (2187I) (1099511627776I) false
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 (2189I) (3I) false
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 (1099511627775I) (1099511627775I) true
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 (246I) (246I) true
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 (65537I) (3I) false
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 (240I) (16777216I) false
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 (1099511627776I) (242I) false
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 (16777215I) (16777216I) false
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 (4722366482869645213696I) (65537I) false
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 (246I) (245I) false
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 (81I) (246I) false
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 (8192I) (27I) false
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 (16777215I) (245I) false
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 (16777216I) (240I) false
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 (246I) (65536I) false
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 (2187I) (245I) false
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 (244I) (1099511627776I) false
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 (5I) (1I) false
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 (65537I) (6I) false
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 (65537I) (65537I) true
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 (4I) (1099511627775I) false
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 (2I) (16777217I) false
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 (2188I) (2187I) false
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 (1099511627776I) (1I) false
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 (2I) (4722366482869645213695I) false
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 (240I) (2188I) false
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 (27I) (16777217I) false
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 (82I) (4722366482869645213697I) false
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 (1099511627776I) (1099511627777I) false
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 (4722366482869645213695I) (2188I) false
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 (1099511627775I) (1099511627776I) false
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 (2187I) (2188I) false
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 (1099511627775I) (244I) false
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 (244I) (244I) true
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 (246I) (243I) false
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 (2187I) (2187I) true
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 (1099511627775I) (5I) false
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 (4I) (246I) false
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 (16777215I) (4I) false
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 (2186I) (2187I) false
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 (1099511627777I) (2187I) false
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 (16777216I) (27I) false
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 (2186I) (2186I) true
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 (65537I) (1099511627776I) false
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 (2187I) (16777216I) false
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 (246I) (16777217I) false
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 (65538I) (65536I) false
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 (1099511627777I) (3I) false
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 (80I) (2188I) false
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 (27I) (245I) false
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 (83I) (82I) false
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 (3I) (4722366482869645213695I) false
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 (247I) (246I) false
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 (1099511627777I) (4722366482869645213696I) false
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 (83I) (81I) false
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 (4722366482869645213697I) (4722366482869645213695I) false
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 (5I) (245I) false
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 (247I) (247I) true
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 (246I) (247I) false
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 (81I) (4722366482869645213696I) false
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 (1I) (4I) true
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 (243I) (65536I) false
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 (244I) (27I) false
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 (246I) (2189I) false
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 (2187I) (16777215I) false
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 (246I) (16777215I) false
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 (27I) (27I) true
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 (4I) (4722366482869645213696I) false
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 (245I) (2189I) false
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 (5I) (3I) false
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 (16777216I) (2188I) false
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 (1099511627778I) (243I) false
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 (2188I) (1099511627777I) false
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 (27I) (2188I) false
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 (2188I) (6I) false
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 (16777216I) (28I) false
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 (2187I) (6I) false
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 (4722366482869645213696I) (27I) false
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 (2I) (82I) false
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 (245I) (246I) false
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 (2I) (1099511627778I) false
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 (16777215I) (27I) false
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 (4722366482869645213695I) (2I) false
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 (1099511627778I) (241I) false
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 (244I) (65537I) false
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 (80I) (243I) false
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 (1099511627777I) (16777216I) false
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 (241I) (240I) false
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 (246I) (2I) false
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 (8192I) (1099511627778I) false
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 (4722366482869645213696I) (244I) false
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 (246I) (244I) false
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 (65536I) (4722366482869645213697I) false
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 (2186I) (3I) false
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 (82I) (4722366482869645213695I) false
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 (246I) (4722366482869645213695I) false
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 (16777216I) (6I) false
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 (27I) (28I) false
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 (66I) (95I) false
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 (26I) (246I) false
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 (2187I) (2186I) false
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 (4722366482869645213698I) (4722366482869645213695I) false
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 (246I) (1099511627776I) false
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 (4I) (2188I) false
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 (66I) (66I) true
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 (4I) (82I) false
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 (81I) (243I) false
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 (4722366482869645213697I) (4722366482869645213697I) true
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 (81I) (16777216I) false
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 (1I) (27I) true
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 (95I) (4I) false
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 (3I) (242I) false
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 (241I) (82I) false
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 (65538I) (65537I) false
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 (65536I) (26I) false
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 (81I) (65538I) false
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 (1I) (245I) true
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 (1099511627778I) (1099511627777I) false
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 (2I) (3I) false
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 (242I) (82I) false
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 (240I) (65537I) false
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 (1099511627778I) (1099511627778I) true
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 (2186I) (1099511627775I) false
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 (244I) (6I) false
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 (83I) (1I) false
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 (8192I) (8192I) true
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 (2187I) (242I) false
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 (65537I) (27I) false
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 (2186I) (5I) false
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 (247I) (4722366482869645213697I) false
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 (28I) (2190I) false
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 (0I) (1I) false
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 (1099511627775I) (1I) false
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 (4I) (80I) false
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 (245I) (1099511627775I) false
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 (1I) (2I) true
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 (65538I) (65538I) true
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 (4722366482869645213695I) (81I) false
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 (4722366482869645213693I) (4722366482869645213693I) true
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 (241I) (65538I) false
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 (2187I) (1099511627774I) false
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 (65537I) (81I) false
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 (4722366482869645213696I) (2187I) false
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 (1099511627776I) (2190I) false
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 (16777215I) (2188I) false
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 (242I) (1I) false
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 (1099511627777I) (1099511627777I) true
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 (4722366482869645213696I) (3I) false
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 (96I) (4I) false
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 (242I) (2190I) false
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 (2186I) (82I) false
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 (242I) (241I) false
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 (1099511627777I) (1099511627776I) false
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 (16777215I) (26I) false
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 (65536I) (5I) false
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 (1099511627776I) (4722366482869645213693I) false
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 (2190I) (241I) false
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 (3I) (16777217I) false
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 (1099511627775I) (1099511627774I) false
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 (1099511627778I) (4722366482869645213695I) false
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 (245I) (247I) false
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 (16777217I) (2188I) false
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 (245I) (4I) false
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 (66I) (16777214I) false
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 (65537I) (2185I) false
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 (1I) (3I) true
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 (2188I) (1099511627776I) false
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 (65538I) (244I) false
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 (94I) (95I) false
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 (81I) (82I) false
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 (65537I) (2188I) false
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 (1099511627775I) (2I) false
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 (29I) (243I) false
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 (65537I) (28I) false
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 (8193I) (8192I) false
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 (4722366482869645213698I) (2189I) false
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 (244I) (245I) false
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 (6I) (2I) false
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 (1099511627778I) (1099511627779I) false
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 (27I) (1099511627776I) false
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 (2186I) (4722366482869645213696I) false
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 (247I) (8192I) false
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 ((-1I)) (0I) false
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 (1099511627776I) (244I) false
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 (1099511627777I) (26I) false
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 (6I) (4I) false
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 (2189I) (241I) false
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 (1099511627778I) (2188I) false
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 (1099511627774I) (1I) false
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 (28I) (16777216I) false
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 (3I) (16777216I) false
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 (4722366482869645213698I) (246I) false
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 (65537I) (65538I) false
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 (4722366482869645213698I) (4722366482869645213698I) true
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 (1099511627776I) (3I) false
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 (4722366482869645213696I) (66I) false
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 (6I) (16777215I) false
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 (83I) (95I) false
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 (8193I) (2I) false
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 (244I) (2188I) false
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 (16777218I) (81I) false
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 (5I) (26I) false
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 (81I) (66I) false
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 ((-1I)) ((-2I)) false
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 (1I) (244I) true
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 (247I) (4722366482869645213698I) false
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 (2187I) (65536I) false
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 (1099511627774I) ((-2I)) false
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 ((-2I)) (0I) false
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 (82I) (27I) false
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 (29I) (81I) false
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 (4722366482869645213693I) (96I) false
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 (82I) (81I) false
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 (2I) (1099511627776I) false
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 (1I) (246I) true
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 (81I) (2187I) false
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 (83I) (1099511627775I) false
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 (4722366482869645213695I) (16777217I) false
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 (80I) (1099511627774I) false
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 (242I) (243I) false
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 (82I) (6I) false
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 (246I) (81I) false
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 (243I) (1099511627775I) false
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 (16777217I) (2185I) false
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 (1099511627774I) (80I) false
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 (6I) ((-2I)) false
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 (1I) (8192I) true
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 (1099511627777I) (4722366482869645213695I) false
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 (4722366482869645213695I) (1099511627776I) false
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 (4722366482869645213695I) (4722366482869645213694I) false
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 (27I) (26I) false
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 (83I) (80I) false
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 (4I) (27I) false
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 (29I) (82I) false
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 (1099511627778I) (4722366482869645213693I) false
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 (247I) (28I) false
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 (16777214I) (16777215I) false
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 (1099511627774I) (242I) false
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 (242I) (3I) false
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 (247I) (1099511627776I) false
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 (2188I) (241I) false
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 (246I) (3I) false
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 (80I) (80I) true
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 (16777215I) (2I) false
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 (66I) (4722366482869645213696I) false
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 (242I) (96I) false
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 (4722366482869645213694I) (4722366482869645213694I) true
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 (81I) (16777215I) false
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 (4722366482869645213694I) (244I) false
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 (96I) (242I) false
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 (1I) (65537I) true
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 (2189I) (82I) false
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 (246I) (1099511627778I) false
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 ((-2I)) ((-2I)) true
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 (16777215I) (16777215I) true
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 (4722366482869645213696I) (16777216I) true
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 (2187I) (1099511627775I) false
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 (8193I) (4I) false
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 ((-1I)) (1099511627775I) false
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 (4I) (65537I) false
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 (16777217I) (2187I) false
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 (2190I) (4722366482869645213695I) false
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 (240I) (16777217I) false
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 (26I) ((-2I)) false
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 (82I) (4722366482869645213698I) false
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 (26I) (26I) true
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 (4I) (6I) false
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 (240I) (241I) false
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 (1099511627778I) (82I) false
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 (4I) (65535I) false
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 (16777217I) (1099511627778I) false
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 (8191I) (82I) false
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 (16777217I) (243I) false
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 (96I) (65537I) false
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 (1099511627776I) (1099511627776I) true
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 (95I) (96I) false
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 (27I) (4722366482869645213695I) false
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 (244I) (8191I) false
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 (1099511627774I) (244I) false
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 (65536I) (247I) false
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 (243I) (2189I) false
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 (1099511627774I) (16777215I) false
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 (95I) (2I) false
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 (80I) (3I) false
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 (244I) (4722366482869645213696I) false
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 (4722366482869645213695I) (82I) false
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 (4722366482869645213695I) (8193I) false
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 (2190I) (16777217I) false
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 (247I) (245I) false
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 (80I) (4722366482869645213694I) false
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 (16777214I) (27I) false
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 ((-2I)) (5I) false
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 (1099511627779I) (65536I) false
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 (2187I) (95I) false
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 (241I) (1099511627776I) false
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 ((-1I)) (67I) false
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 (95I) (95I) true
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 (2190I) (65536I) false
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 (6I) (242I) false
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 (95I) (4722366482869645213694I) false
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 (247I) (2I) false
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 (241I) (65536I) false
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 (241I) (239I) false
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 (1I) (1099511627778I) true
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 (247I) (4722366482869645213696I) false
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 (244I) (95I) false
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 (8192I) (246I) false
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 (241I) (66I) false
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 (16777216I) (65537I) false
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 (244I) (16777214I) false
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 (97I) (242I) false
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 (29I) (29I) true
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 (3I) (241I) false
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 (8192I) (16777216I) false
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 (96I) (3I) false
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 (248I) (2185I) false
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 (241I) (241I) true
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 (16777215I) (65536I) false
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 (80I) (245I) false
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 (245I) (95I) false
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 (2187I) (1099511627779I) false
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 (2187I) (2I) false
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 (2189I) (1099511627779I) false
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 (67I) (67I) true
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 (4722366482869645213694I) (4722366482869645213693I) false
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 (1I) (4722366482869645213695I) true
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 (3I) (246I) false
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 (16777215I) (16777214I) false
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 (82I) (2188I) false
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 (80I) (5I) false
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 (80I) (1099511627775I) false
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 (2186I) (245I) false
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 (4I) (2190I) false
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 (4722366482869645213697I) (95I) false
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 (2189I) (2I) false
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 (67I) (1099511627779I) false
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 (240I) (6I) false
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 (4722366482869645213699I) (4722366482869645213695I) false
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 (4722366482869645213697I) (65537I) false
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 (244I) (4I) false
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 (81I) (2I) false
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 (65537I) (83I) false
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 (4722366482869645213696I) (8192I) false
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 (2190I) (4722366482869645213696I) false
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 (1099511627777I) (1099511627778I) false
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 (81I) (4722366482869645213695I) false
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 (8192I) (8193I) false
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 (246I) (2188I) false
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 (2189I) (2190I) false
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 (80I) (16777216I) false
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 (242I) (1099511627778I) false
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 (93I) (93I) true
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 (95I) (246I) false
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 (7I) (7I) true
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 (2190I) (2190I) true
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 (1099511627774I) (4722366482869645213699I) false
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 (241I) (242I) false
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 (240I) (244I) false
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 (248I) (82I) false
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 (244I) (1099511627775I) false
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 (65537I) (82I) false
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 (1099511627775I) (242I) false
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 (16777215I) (240I) false
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 (3I) (244I) false
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 (16777214I) (16777216I) false
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 (2I) (27I) false
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 (28I) (28I) true
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 (4722366482869645213696I) (80I) false
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 (242I) (1099511627775I) false
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 (247I) (1099511627779I) false
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 (65536I) (65538I) false
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 (241I) (16777216I) false
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 (16777216I) (66I) false
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 (81I) (28I) false
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 (2186I) (16777215I) false
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 (2190I) (245I) false
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 (1099511627776I) (2191I) false
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 (0I) (2I) false
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 ((-8I)) (2I) false
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 (16I) ((-2I)) true
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 ((-1I)) (1I) false
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 (0I) (0I) true
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 ((-1I)) (2I) false
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 (10I) ((-3I)) false
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 (3I) (1000000I) false
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 (101I) (101I) true
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 (2I) (8192I) false
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 (4722366482869645213695I) (6I) false
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 (2I) (65537I) false
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 (8193I) (3I) false
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 (3I) (81I) false
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 (4722366482869645213695I) (16777216I) false
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 (8I) (8I) true
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 (16777216I) (4722366482869645213695I) false
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 (5I) (8193I) false
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 (2186I) (4I) false
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 (8I) (245I) false
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 (5I) (246I) false
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 (65536I) (4722366482869645213696I) false
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 (4I) (2186I) false
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 (243I) (65537I) false
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 (28I) (245I) false
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 (16777216I) (3I) false
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 (243I) (28I) false
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 (8192I) (245I) false
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 (5I) (81I) false
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 (4722366482869645213695I) (2186I) false
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 (246I) (2187I) false
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 (81I) (4I) false
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 (6I) (8193I) false
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 (28I) (8192I) false
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 (65537I) (8I) false
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 (8191I) (245I) false
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 (244I) (3I) false
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 (65536I) (1I) false
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 (247I) (2187I) false
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 (65537I) (2I) false
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 (3I) (243I) false
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 (8191I) (8I) false
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 (2I) (1I) false
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 (2187I) (4I) false
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 (246I) (4I) false
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 (8190I) (8191I) false
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 (246I) (8I) false
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 (1099511627776I) (4722366482869645213696I) false
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 (65535I) (65535I) true
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 (4722366482869645213695I) (2185I) false
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 (245I) (81I) false
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 (1I) (2187I) true
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 (5I) (2186I) false
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 (1I) (1099511627776I) true
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 (246I) (8192I) false
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 (25I) (26I) false
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 (244I) (5I) false
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 (4722366482869645213694I) (4722366482869645213695I) false
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 (4722366482869645213695I) (2187I) false
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 (25I) (246I) false
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 (1099511627777I) (2I) false
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 (65536I) (6I) false
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 (2186I) (8191I) false
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 (28I) (65536I) false
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 (4722366482869645213696I) (8I) true
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 (4722366482869645213695I) (5I) false
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 (6I) (3I) false
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 (5I) (65535I) false
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 (3I) (27I) false
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 (245I) (2I) false
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 (243I) (27I) false
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 (28I) (65537I) false
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 (8192I) (2187I) false
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 (1I) (8193I) true
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 (2I) (1099511627777I) false
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 (8194I) (3I) false
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 (5I) (8I) false
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 (1099511627776I) (8192I) false
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 (1099511627776I) (8193I) false
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 (2187I) (1099511627777I) false
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 (4722366482869645213696I) (7I) false
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 (65537I) (2187I) false
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 (26I) (3I) false
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 (28I) (5I) false
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 (3I) (4722366482869645213694I) false
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 (5I) (8194I) false
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 (7I) (6I) false
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 (1099511627776I) (81I) false
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 (25I) (3I) false
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 (8192I) (247I) false
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 (4722366482869645213694I) (3I) false
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 (7I) (8I) false
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 (4722366482869645213695I) (8194I) false
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 (2I) (8193I) false
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 (246I) (8191I) false
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 (1099511627776I) (2186I) false
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 (243I) (8192I) false
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 (0I) (3I) false
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 (4722366482869645213694I) (4722366482869645213696I) false
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 (4722366482869645213694I) (16777216I) false
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 (7I) (5I) false
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 (65536I) (65535I) false
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 (4722366482869645213694I) (2186I) false
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 (7I) (4I) false
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 (5I) (8195I) false
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 (6I) (8I) false
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 (4722366482869645213694I) (2187I) false
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 (29I) (5I) false
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 (3I) (28I) false
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 (5I) (8192I) false
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 (2186I) (1I) false
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 (65537I) (4722366482869645213696I) false
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 (9I) (8I) false
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 (16777216I) (1I) false
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 (2187I) (8195I) false
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 (8190I) (4722366482869645213695I) false
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 (2187I) (26I) false
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 (1I) (0I) true
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 (247I) (3I) false
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 (5I) (4722366482869645213694I) false
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 (16777216I) (4722366482869645213696I) false
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 (247I) (5I) false
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 (9I) (4722366482869645213694I) false
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 (246I) (82I) false
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 (4722366482869645213695I) (8195I) false
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 (5I) (7I) false
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 (246I) (2186I) false
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 (25I) (2186I) false
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 (243I) (245I) false
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 (1099511627779I) (2186I) false
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 (8190I) (27I) false
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 (2187I) ((-99I)) false
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 (8I) (65535I) false
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 (10I) (9I) false
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 (65536I) (27I) false
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 (4722366482869645213694I) (9I) false
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 (9I) (4I) false
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 (29I) (3I) false
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 (2185I) (2185I) true
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 (9I) (65536I) false
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 (28I) (8191I) false
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 (65536I) (3I) false
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 (4722366482869645213695I) (26I) false
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 (25I) (1I) false
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 (244I) (29I) false
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 (0I) (82I) false
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 (4722366482869645213696I) (5I) false
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 (4722366482869645213693I) (82I) false
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 (4I) (4722366482869645213695I) false
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 (4722366482869645213695I) (65535I) false
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 (2187I) (7I) false
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 (2I) (8194I) false
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 (4722366482869645213695I) (9I) false
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 (245I) (65537I) false
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 (8195I) (4722366482869645213696I) false
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 (29I) (2185I) false
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 (8I) (4722366482869645213695I) false
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 (247I) (6I) false
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 ((-99I)) ((-99I)) true
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 (2I) (7I) false
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 (245I) (1099511627779I) false
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 (7I) (2I) false
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 (5I) (4722366482869645213696I) false
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 (8190I) (7I) false
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 (9I) (1099511627777I) false
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 (8194I) (4722366482869645213696I) false
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 (8195I) (2187I) false
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 (8I) (7I) false
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 (65537I) (247I) false
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 (6I) (247I) false
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 (2186I) (8192I) false
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 (4722366482869645213696I) (65536I) false
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 (4722366482869645213694I) (246I) false
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 (242I) (245I) false
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 (65538I) (4722366482869645213696I) false
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 (4722366482869645213695I) (8I) false
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 ((-99I)) (4722366482869645213695I) false
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 (28I) (246I) false
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 (6I) (8194I) false
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 (242I) (1099511627779I) false
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 (1099511627779I) (2185I) false
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 (243I) (246I) false
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 (2I) (8191I) false
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 ((-75I)) ((-73I)) false
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 (6I) (1099511627778I) false
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 ((-100I)) (4722366482869645213695I) false
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 (6I) (29I) false
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 (8189I) (8190I) false
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 (242I) (65537I) false
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 (2I) (25I) false
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 (65535I) (4I) false
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 (8194I) (8194I) true
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 (3I) (25I) false
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 (6I) (8195I) false
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 (8193I) (2187I) false
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 (8195I) (65535I) false
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 (1099511627777I) (8192I) false
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 (1099511627779I) (1I) false
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 ((-74I)) ((-75I)) false
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 (3I) (247I) false
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 (2186I) (1099511627779I) false
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 (6I) (16777216I) false
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 (4722366482869645213693I) (4722366482869645213694I) false
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 (2186I) (6I) false
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 (1099511627777I) (65537I) false
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 (8189I) (8189I) true
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 (7I) (4722366482869645213693I) false
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 (8191I) (2188I) false
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 ((-100I)) ((-99I)) false
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 (246I) (4722366482869645213694I) false
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 (245I) (8I) false
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 (2187I) (81I) false
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 (10I) ((-73I)) false
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 (8191I) (247I) false
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 (1099511627779I) (1099511627779I) true
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 (8194I) (8193I) false
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 (4722366482869645213695I) (3I) false
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 (8193I) (8193I) true
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 (8190I) (65535I) false
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 (2186I) (8195I) false
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 (82I) (25I) false
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 (26I) (29I) false
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 (65537I) (8195I) false
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 (8193I) (8194I) false
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 (4722366482869645213695I) (8189I) false
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 (2I) (1099511627779I) false
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 (4722366482869645213696I) (9I) false
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 (3I) ((-74I)) false
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 (65535I) (27I) false
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 (8191I) (65535I) false
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 (8I) (4722366482869645213693I) false
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 (245I) (65538I) false
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 (8190I) (8190I) true
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 (245I) (26I) false
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 (65536I) (4722366482869645213693I) false
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 (50I) (50I) true
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 (2I) ((-73I)) false
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 (6I) (8192I) false
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 (65536I) (10I) false
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 (16777216I) (1099511627778I) false
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 (244I) (8192I) false
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 (8191I) (4722366482869645213693I) false
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 (8192I) (3I) false
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 (4722366482869645213695I) (65537I) false
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 (8195I) (8195I) true
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 (4722366482869645213694I) (5I) false
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 (65537I) (65535I) false
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 (4722366482869645213696I) (8195I) false
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 (4722366482869645213696I) (2189I) false
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 (9I) (8195I) false
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 (2185I) (4722366482869645213695I) false
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 (4722366482869645213694I) (2185I) false
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 (7I) (244I) false
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 (1099511627780I) ((-99I)) false
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 (8191I) (8191I) true
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 (65535I) (65537I) false
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 ((-100I)) (4722366482869645213694I) false
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 (65539I) (65538I) false
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 (1I) (5I) true
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 (16777217I) (3I) false
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 (27I) (65536I) false
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 (9I) (2I) false
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 (9I) (9I) true
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 (8193I) (6I) false
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 (1099511627775I) (2186I) false
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 (25I) (1099511627778I) false
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 (3I) (1I) false
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 (240I) (65536I) false
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 (1099511627780I) ((-100I)) false
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 (2I) (65536I) false
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 (4722366482869645213696I) (246I) false
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 (2I) (65539I) false
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 (1099511627777I) (65534I) false
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 (29I) (28I) false
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 (2187I) (4722366482869645213695I) false
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 ((-56I)) (81I) false
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 ((-74I)) (8192I) false
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 (8I) (242I) false
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 (65536I) (4722366482869645213694I) false
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 (8I) (50I) false
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 (65539I) (4722366482869645213695I) false
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 (1099511627777I) (247I) false
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 (1099511627776I) (16777217I) false
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 (28I) (3I) false
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 (245I) (28I) false
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 (65535I) (65536I) false
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 (65535I) (8191I) false
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 (4722366482869645213696I) (65535I) false
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 (8192I) (6I) false
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 (2I) (247I) false
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 (246I) (1I) false
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 ((-72I)) ((-73I)) false
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 (2187I) (65535I) false
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 (8194I) (8190I) false
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 (65534I) (6I) false
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 (2186I) (8I) false
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 (8193I) (2188I) false
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 (50I) (242I) false
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 (8195I) (11I) false
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 (245I) ((-72I)) false
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 (8193I) ((-16I)) false
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 (246I) (1099511627779I) false
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 (8190I) (4I) false
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 (246I) (9I) false
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 (4722366482869645213695I) (8191I) false
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 (16777216I) (8191I) false
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 (244I) (65538I) false
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 (8193I) (1099511627775I) false
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 (1099511627778I) (1I) false
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 (241I) ((-99I)) false
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 (5I) (2187I) false
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 (6I) (246I) false
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 (1099511627779I) (1099511627780I) false
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 (65537I) (8192I) false
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 (2185I) (2187I) false
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 (4I) (8191I) false
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 ((-101I)) (4722366482869645213695I) false
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 ((-71I)) ((-73I)) false
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 (29I) (30I) false
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 (8191I) ((-100I)) false
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 ((-72I)) (6I) false
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 (1099511627777I) (2186I) false
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 (8190I) (3I) false
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 (8194I) (16777217I) false
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 ((-99I)) (65535I) false
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 (2I) (4722366482869645213696I) false
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 (7I) (65536I) false
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 (8190I) (2187I) false
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 (26I) (4I) false
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 (65534I) (246I) false
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 (1099511627780I) (245I) false
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 (51I) (242I) false
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 (65536I) (29I) false
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 (4I) (1I) false
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 (2188I) ((-99I)) false
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 ((-71I)) (2187I) false
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 (8I) (28I) false
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 (2187I) ((-72I)) false
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 (11I) (2185I) false
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 (4722366482869645213695I) (1099511627780I) false
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 (4722366482869645213697I) (82I) false
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 (1099511627775I) (4722366482869645213695I) false
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 ((-56I)) (245I) false
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 (1099511627780I) ((-16I)) false
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 (243I) ((-70I)) false
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 (1099511627775I) (65536I) false
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 (1099511627778I) (5I) false
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 (47I) (82I) false
    printfn "ok 903 HEP_OK_TOKEN"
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
    printfn "OK"
    0
