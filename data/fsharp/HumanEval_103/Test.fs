module Test

open System
open Solution

let check (c: int) (n: int64) (m: int64) (expected: string option) : unit =
    let result = roundedAvg n m
    if result <> expected then
        failwithf "case %d: roundedAvg %d %d returned %A, expected %A" c n m result expected

let chunk0000 () =
    check 0 1L 5L ((Some "0b11"))
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 7L 13L ((Some "0b1010"))
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 964L 977L ((Some "0b1111001010"))
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 996L 997L ((Some "0b1111100100"))
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 560L 851L ((Some "0b1011000010"))
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 185L 546L ((Some "0b101101110"))
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 362L 496L ((Some "0b110101101"))
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 350L 902L ((Some "0b1001110010"))
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 197L 233L ((Some "0b11010111"))
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 7L 5L None
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 5L 1L None
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 5L 5L ((Some "0b101"))
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 1L 1L ((Some "0b1"))
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 3L 9L ((Some "0b110"))
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 25L 35L ((Some "0b11110"))
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 10L 30L ((Some "0b10100"))
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 100L 200L ((Some "0b10010110"))
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 15L 15L ((Some "0b1111"))
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 10L 10L ((Some "0b1010"))
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 50L 100L ((Some "0b1001011"))
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 15L 100L ((Some "0b111010"))
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 200L 30L None
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 51L 100L ((Some "0b1001100"))
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 51L 50L None
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 30L 200L ((Some "0b1110011"))
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 3L 101L ((Some "0b110100"))
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 35L 35L ((Some "0b100011"))
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 4L 3L None
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 50L 50L ((Some "0b110010"))
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 4L 9L ((Some "0b110"))
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 9L 50L ((Some "0b11110"))
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 6L 5L None
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 3L 6L ((Some "0b100"))
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 9L 9L ((Some "0b1001"))
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 6L 6L ((Some "0b110"))
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 30L 201L ((Some "0b1110100"))
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 25L 25L ((Some "0b11001"))
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 15L 16L ((Some "0b10000"))
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 9L 6L None
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 200L 6L None
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 3L 16L ((Some "0b1010"))
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 9L 3L None
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 1L 200L ((Some "0b1100100"))
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 201L 200L None
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 16L 30L ((Some "0b10111"))
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 6L 7L ((Some "0b110"))
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 201L 25L None
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 14L 15L ((Some "0b1110"))
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 2L 9L ((Some "0b110"))
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 10L 6L None
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 10L 4L None
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 7L 30L ((Some "0b10010"))
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 16L 5L None
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 9L 10L ((Some "0b1010"))
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 2L 2L ((Some "0b10"))
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 101L 16L None
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 6L 4L None
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 16L 16L ((Some "0b10000"))
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 49L 49L ((Some "0b110001"))
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 101L 200L ((Some "0b10010110"))
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 29L 30L ((Some "0b11110"))
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 7L 3L None
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 15L 14L None
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 201L 31L None
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 4L 2L None
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 201L 201L ((Some "0b11001001"))
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 2L 7L ((Some "0b100"))
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 2L 10L ((Some "0b110"))
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 4L 1L None
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 15L 25L ((Some "0b10100"))
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 30L 16L None
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 8L 31L ((Some "0b10100"))
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 5L 3L None
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 4L 4L ((Some "0b100"))
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 31L 30L None
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 3L 1L None
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 14L 32L ((Some "0b10111"))
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 7L 10L ((Some "0b1000"))
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 10L 5L None
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 202L 25L None
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 202L 15L None
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 999999L 1000000L ((Some "0b11110100001001000000"))
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 10000L 12000L ((Some "0b10101011111000"))
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 54321L 98765L ((Some "0b10010101011111111"))
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 123456L 789012L ((Some "0b1101111011000101010"))
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 1L 100000L ((Some "0b1100001101010000"))
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 100L 1000L ((Some "0b1000100110"))
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 3000L 5000L ((Some "0b111110100000"))
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 99998L 100003L ((Some "0b11000011010100000"))
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 10000L 20000L ((Some "0b11101010011000"))
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 3000L 20000L ((Some "0b10110011101100"))
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 100L 12001L ((Some "0b1011110100010"))
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 3000L 1000000L ((Some "0b1111010011011111100"))
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 3000L 3000L ((Some "0b101110111000"))
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 1000L 100L None
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 100000L 1L None
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 100003L 100003L ((Some "0b11000011010100011"))
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 3000L 1000001L ((Some "0b1111010011011111100"))
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 5000L 100003L ((Some "0b1100110100010110"))
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 100003L 1L None
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 3000L 999999L ((Some "0b1111010011011111100"))
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 101L 1L None
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 123456L 20001L None
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 1000000L 100L None
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 1000L 10L None
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 1000001L 20000L None
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 20001L 100003L ((Some "0b1110101001100010"))
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 54322L 54321L None
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 3000L 3001L ((Some "0b101110111000"))
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 2999L 3001L ((Some "0b101110111000"))
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 20000L 20000L ((Some "0b100111000100000"))
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 19999L 20000L ((Some "0b100111000100000"))
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 1000L 1000L ((Some "0b1111101000"))
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 1000000L 1000000L ((Some "0b11110100001001000000"))
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 999999L 3000L None
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 3001L 3001L ((Some "0b101110111001"))
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 999999L 999999L ((Some "0b11110100001000111111"))
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 3001L 1000000L ((Some "0b1111010011011111100"))
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 1L 12000L ((Some "0b1011101110000"))
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 789012L 100002L None
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 75L 100003L ((Some "0b1100001101110111"))
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 75L 12000L ((Some "0b1011110010110"))
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 1L 3001L ((Some "0b10111011101"))
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 99L 100000L ((Some "0b1100001110000010"))
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 999999L 1000L None
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 10000L 98765L ((Some "0b1101010001101110"))
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 100L 100L ((Some "0b1100100"))
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 999999L 1000001L ((Some "0b11110100001001000000"))
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 100003L 20000L None
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 100L 99L None
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 1000L 1000001L ((Some "0b1111010001100010100"))
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 100002L 3000L None
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 99L 1L None
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 54321L 100L None
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 100000L 2L None
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 99L 20000L ((Some "0b10011101000010"))
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 54321L 101L None
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 99998L 100000L ((Some "0b11000011010011111"))
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 100001L 1L None
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 100002L 100003L ((Some "0b11000011010100010"))
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 100001L 20000L None
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 19999L 100001L ((Some "0b1110101001100000"))
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 75L 75L ((Some "0b1001011"))
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 1000000L 999999L None
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 5000L 5000L ((Some "0b1001110001000"))
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 2L 54322L ((Some "0b110101000011010"))
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 99L 99L ((Some "0b1100011"))
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 1000000L 54322L None
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 19998L 100001L ((Some "0b1110101001100000"))
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 54321L 54321L ((Some "0b1101010000110001"))
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 10L 1L None
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 20001L 99997L ((Some "0b1110101001011111"))
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 101L 99997L ((Some "0b1100001110000001"))
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 99997L 100L None
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 999998L 999999L ((Some "0b11110100001000111110"))
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 54321L 54322L ((Some "0b1101010000110010"))
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 54321L 12000L None
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 999998L 12000L None
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 10L 9L None
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 100001L 789012L ((Some "0b1101100100001011010"))
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 123456L 98765L None
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 20000L 99L None
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 999997L 123456L None
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 75L 99997L ((Some "0b1100001101110100"))
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 100005L 789012L ((Some "0b1101100100001011100"))
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 99999L 99L None
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 101L 100000L ((Some "0b1100001110000010"))
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 101L 1000L ((Some "0b1000100110"))
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 54322L 789012L ((Some "0b1100110111100100011"))
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 101L 100001L ((Some "0b1100001110000011"))
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 10L 11L ((Some "0b1010"))
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 999999L 12000L None
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 3001L 99999L ((Some "0b1100100100101100"))
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 5000L 3000L None
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 99997L 99997L ((Some "0b11000011010011101"))
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 789012L 789012L ((Some "0b11000000101000010100"))
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 1000000L 54321L None
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 54321L 99L None
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 1000000L 1000001L ((Some "0b11110100001001000000"))
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 3000L 75L None
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 99999L 99998L None
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 19997L 19998L ((Some "0b100111000011110"))
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 2999L 2999L ((Some "0b101110110111"))
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 100L 98L None
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 99998L 100L None
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 98765L 98765L ((Some "0b11000000111001101"))
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 123456L 99L None
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 100L 99997L ((Some "0b1100001110000000"))
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 1000000L 75L None
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 10000L 2999L None
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 11999L 12000L ((Some "0b10111011100000"))
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 100001L 100000L None
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 5000L 100004L ((Some "0b1100110100010110"))
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 3000L 12001L ((Some "0b1110101001100"))
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 999998L 999998L ((Some "0b11110100001000111110"))
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 54320L 54321L ((Some "0b1101010000110000"))
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 12000L 1000000L ((Some "0b1111011100010010000"))
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 3001L 123456L ((Some "0b1111011011111100"))
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 99999L 20000L None
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 100001L 789013L ((Some "0b1101100100001011011"))
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 20000L 19998L None
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 20001L 12001L None
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 54323L 54321L None
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 98L 12000L ((Some "0b1011110100001"))
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 12000L 12000L ((Some "0b10111011100000"))
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 999999L 100L None
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 54320L 12000L None
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 10000L 75L None
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 3000L 99997L ((Some "0b1100100100101010"))
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 100L 19997L ((Some "0b10011101000000"))
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 1000000L 2999L None
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 2L 100000L ((Some "0b1100001101010001"))
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 999997L 3001L None
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 3001L 3000L None
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 100005L 100003L None
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 100001L 100001L ((Some "0b11000011010100001"))
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 100000L 100000L ((Some "0b11000011010100000"))
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 20001L 20001L ((Some "0b100111000100001"))
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 19999L 1L None
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 2L 123456L ((Some "0b1111000100100001"))
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 2L 1000L ((Some "0b111110101"))
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 10L 999998L ((Some "0b1111010000100100100"))
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 99998L 99L None
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 3001L 2999L None
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 12001L 12000L None
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 98L 99L ((Some "0b1100010"))
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 3000L 2999L None
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 100L 999998L ((Some "0b1111010000101010001"))
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 101L 101L ((Some "0b1100101"))
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 99999L 100L None
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 100L 54320L ((Some "0b110101001001010"))
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 12000L 11998L None
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 54321L 999998L ((Some "0b10000000101100111000"))
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 9999L 9999L ((Some "0b10011100001111"))
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 99997L 999999L ((Some "0b10000110010001101110"))
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 98L 100002L ((Some "0b1100001110000010"))
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 54321L 1000000L ((Some "0b10000000101100111000"))
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 75L 11999L ((Some "0b1011110010101"))
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 98L 98L ((Some "0b1100010"))
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 10001L 10001L ((Some "0b10011100010001"))
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 12001L 12001L ((Some "0b10111011100001"))
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 789013L 789013L ((Some "0b11000000101000010101"))
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 19998L 1000001L ((Some "0b1111100100000110000"))
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 54320L 3001L None
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 100L 99998L ((Some "0b1100001110000001"))
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 73L 92L ((Some "0b1010010"))
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 100001L 100004L ((Some "0b11000011010100010"))
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 54320L 54320L ((Some "0b1101010000110000"))
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 100004L 100003L None
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 1L 5000L ((Some "0b100111000100"))
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 100000L 100001L ((Some "0b11000011010100000"))
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 54322L 99L None
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 20001L 54322L ((Some "0b1001000100101010"))
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 100004L 99997L None
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 3000L 3002L ((Some "0b101110111001"))
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 789013L 100004L None
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 789013L 1000000L ((Some "0b11011010011000101010"))
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 1000000L 1L None
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 98765L 4999L None
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 3001L 1L None
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 99L 20001L ((Some "0b10011101000010"))
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 2999L 3000L ((Some "0b101110111000"))
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 54321L 54323L ((Some "0b1101010000110010"))
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 99997L 54323L None
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 54320L 3002L None
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 99999L 20001L None
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 20001L 11998L None
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 999999L 92L None
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 19998L 20000L ((Some "0b100111000011111"))
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 100002L 19998L None
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 1000L 3000L ((Some "0b11111010000"))
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 10001L 100001L ((Some "0b1101011011011001"))
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 3000L 789012L ((Some "0b1100000101011100110"))
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 1000000L 999998L None
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 2L 1L None
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 100001L 10L None
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 3002L 3001L None
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 99998L 99998L ((Some "0b11000011010011110"))
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 10L 1000000L ((Some "0b1111010000100100101"))
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 100002L 10L None
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 3001L 100003L ((Some "0b1100100100101110"))
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 3001L 20000L ((Some "0b10110011101100"))
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 20000L 10000L None
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 1L 2L ((Some "0b10"))
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 1L 19998L ((Some "0b10011100010000"))
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 1L 20001L ((Some "0b10011100010001"))
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 1000000L 789013L None
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 1000001L 1000001L ((Some "0b11110100001001000001"))
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 100L 101L ((Some "0b1100100"))
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 2L 99L ((Some "0b110010"))
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 20000L 100002L ((Some "0b1110101001100001"))
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 9999L 3000L None
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 2L 92L ((Some "0b101111"))
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 100002L 100002L ((Some "0b11000011010100010"))
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 4999L 20001L ((Some "0b11000011010100"))
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 54322L 54322L ((Some "0b1101010000110010"))
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 12000L 19998L ((Some "0b11111001111111"))
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 1L 10L ((Some "0b110"))
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 9L 75L ((Some "0b101010"))
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 789011L 789011L ((Some "0b11000000101000010011"))
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 2999L 54321L ((Some "0b110111111110100"))
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 54322L 100L None
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 3001L 999999L ((Some "0b1111010011011111100"))
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 12000L 999999L ((Some "0b1111011100010010000"))
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 123456L 1000000L ((Some "0b10001001001001000000"))
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 3002L 75L None
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 3000L 2998L None
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 1000001L 73L None
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 100001L 5000L None
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 5000L 92L None
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 100003L 5000L None
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 100004L 100004L ((Some "0b11000011010100100"))
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 20001L 123456L ((Some "0b10001100000110000"))
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 99999L 100000L ((Some "0b11000011010100000"))
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 1L 100L ((Some "0b110010"))
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 20001L 20000L None
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 20000L 3001L None
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 1000000L 100004L None
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 12001L 11998L None
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 20001L 98765L ((Some "0b1110011111110111"))
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 99L 100L ((Some "0b1100100"))
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 19997L 100000L ((Some "0b1110101001011110"))
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 2999L 54322L ((Some "0b110111111110100"))
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 99997L 10001L None
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 75L 20000L ((Some "0b10011100110110"))
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 3000L 99999L ((Some "0b1100100100101100"))
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 101L 100L None
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 100L 19998L ((Some "0b10011101000001"))
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 20002L 99997L ((Some "0b1110101001100000"))
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 2998L 3001L ((Some "0b101110111000"))
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 5001L 99998L ((Some "0b1100110100010100"))
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 99998L 19999L None
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 10L 99997L ((Some "0b1100001101010100"))
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 98766L 98765L None
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 100001L 100003L ((Some "0b11000011010100010"))
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 3000L 12000L ((Some "0b1110101001100"))
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 20000L 12000L None
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 100001L 999999L ((Some "0b10000110010001110000"))
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 2L 54323L ((Some "0b110101000011010"))
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 1000000L 10L None
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 5001L 102L None
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 1000000L 3000L None
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 54320L 5000L None
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 19998L 99L None
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 2998L 2998L ((Some "0b101110110110"))
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 98765L 75L None
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 999997L 100004L None
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 789011L 99997L None
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 100000L 20001L None
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 789014L 11998L None
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 789014L 789014L ((Some "0b11000000101000010110"))
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 4999L 3000L None
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 101L 54322L ((Some "0b110101001001100"))
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 98L 100003L ((Some "0b1100001110000010"))
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 11999L 11998L None
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 102L 5001L ((Some "0b100111111000"))
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 4998L 4999L ((Some "0b1001110000110"))
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 100001L 1000L None
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 10L 100L ((Some "0b110111"))
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 12000L 999997L ((Some "0b1111011100010001110"))
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 100002L 3002L None
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 100002L 99999L None
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 75L 9999L ((Some "0b1001110101101"))
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 3000L 98L None
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 11999L 11999L ((Some "0b10111011011111"))
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 3000L 98765L ((Some "0b1100011011000010"))
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 1000001L 2998L None
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 999997L 999998L ((Some "0b11110100001000111110"))
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 12001L 999999L ((Some "0b1111011100010010000"))
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 19997L 19996L None
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 2L 999L ((Some "0b111110100"))
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 19997L 19997L ((Some "0b100111000011101"))
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 98L 11998L ((Some "0b1011110100000"))
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 99998L 98765L None
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 1000000L 101L None
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 100005L 20001L None
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 74L 101L ((Some "0b1011000"))
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 4998L 1L None
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 99L 19999L ((Some "0b10011101000001"))
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 123456L 75L None
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 10L 789013L ((Some "0b1100000010100010000"))
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 3001L 3002L ((Some "0b101110111010"))
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 102L 102L ((Some "0b1100110"))
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 100000L 1000001L ((Some "0b10000110010001110000"))
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 100000L 20002L None
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 1L 3000L ((Some "0b10111011100"))
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 98765L 19999L None
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 19996L 20000L ((Some "0b100111000011110"))
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 19997L 100004L ((Some "0b1110101001100000"))
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 54322L 12000L None
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 11999L 1000000L ((Some "0b1111011100010010000"))
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 18L 98765L ((Some "0b1100000011110000"))
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 5000L 100L None
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 101L 99999L ((Some "0b1100001110000010"))
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 5001L 100L None
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 19999L 1000000L ((Some "0b1111100100000110000"))
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 999L 4999L ((Some "0b101110110111"))
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 98765L 9999L None
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 5000L 19997L ((Some "0b11000011010010"))
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 2999L 99L None
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 54321L 20002L None
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 1000001L 92L None
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 100001L 54321L None
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 1L 1000000L ((Some "0b1111010000100100000"))
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 99997L 100000L ((Some "0b11000011010011110"))
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 100002L 99998L None
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 100001L 54320L None
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 54323L 3001L None
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 19999L 999997L ((Some "0b1111100100000101110"))
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 92L 1000000L ((Some "0b1111010000101001110"))
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 12001L 75L None
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 789013L 3000L None
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 102L 1000L ((Some "0b1000100111"))
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 123455L 99L None
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 2999L 2998L None
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 100001L 3001L None
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 999L 10L None
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 101L 11998L ((Some "0b1011110100010"))
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 100002L 74L None
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 2998L 100002L ((Some "0b1100100100101100"))
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 999997L 999997L ((Some "0b11110100001000111101"))
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 54322L 3000L None
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 98L 10001L ((Some "0b1001110111010"))
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 789013L 789012L None
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 102L 19998L ((Some "0b10011101000010"))
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 98765L 99997L ((Some "0b11000010000110101"))
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 5000L 100001L ((Some "0b1100110100010100"))
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 4999L 5000L ((Some "0b1001110001000"))
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 1L 1000001L ((Some "0b1111010000100100001"))
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 789012L 12001L None
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 5001L 19999L ((Some "0b11000011010100"))
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 99997L 99998L ((Some "0b11000011010011110"))
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 1000001L 1000000L None
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 98L 10L None
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 999998L 999997L None
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 999L 7L None
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 100005L 100L None
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 19999L 19999L ((Some "0b100111000011111"))
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 999L 999L ((Some "0b1111100111"))
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 789013L 789014L ((Some "0b11000000101000010110"))
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 123456L 123456L ((Some "0b11110001001000000"))
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 10L 99998L ((Some "0b1100001101010100"))
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 103L 100002L ((Some "0b1100001110000100"))
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 1000000L 9999L None
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 12002L 12001L None
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 17L 98765L ((Some "0b1100000011101111"))
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 73L 999999L ((Some "0b1111010000101000100"))
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 19997L 75L None
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 75L 999999L ((Some "0b1111010000101000101"))
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 100001L 54323L None
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 10L 20002L ((Some "0b10011100010110"))
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 99997L 99999L ((Some "0b11000011010011110"))
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 789012L 54323L None
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 999998L 1000L None
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 11998L 11998L ((Some "0b10111011011110"))
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 100004L 75L None
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 789012L 20001L None
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 99999L 99999L ((Some "0b11000011010011111"))
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 102L 101L None
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 5002L 5001L None
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 3001L 100002L ((Some "0b1100100100101110"))
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 11L 10000L ((Some "0b1001110001110"))
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 1002L 1001L None
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 99996L 99998L ((Some "0b11000011010011101"))
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 789013L 98766L None
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 100006L 12001L None
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 54319L 3001L None
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 54320L 999999L ((Some "0b10000000101100111000"))
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 102L 999L ((Some "0b1000100110"))
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 100000L 999L None
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 3000L 54322L ((Some "0b110111111110101"))
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 998L 998L ((Some "0b1111100110"))
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 100005L 100006L ((Some "0b11000011010100110"))
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 98766L 98766L ((Some "0b11000000111001110"))
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 74L 11998L ((Some "0b1011110010100"))
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 999998L 12001L None
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 11L 9L None
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 54320L 99997L ((Some "0b10010110101100110"))
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 999999L 999998L None
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 123455L 100L None
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 98765L 98766L ((Some "0b11000000111001110"))
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 101L 10L None
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 10L 98765L ((Some "0b1100000011101100"))
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 102L 54320L ((Some "0b110101001001011"))
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 123455L 3000L None
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 54320L 999L None
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 20002L 998L None
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 5002L 12000L ((Some "0b10000100110101"))
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 789012L 98766L None
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 999L 3000L ((Some "0b11111010000"))
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 100000L 99999L None
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 1000000L 73L None
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 10001L 998L None
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 20001L 19998L None
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 5001L 10000L ((Some "0b1110101001100"))
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 1L 73L ((Some "0b100101"))
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 1003L 1000L None
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 100006L 100003L None
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 7L 2999L ((Some "0b10111011111"))
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 12001L 20001L ((Some "0b11111010000001"))
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 3002L 123456L ((Some "0b1111011011111101"))
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 19996L 19996L ((Some "0b100111000011100"))
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 19997L 1000001L ((Some "0b1111100100000101111"))
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 98L 10000L ((Some "0b1001110111001"))
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 100003L 54320L None
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 2L 100003L ((Some "0b1100001101010010"))
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 103L 10L None
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 789012L 98L None
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 2998L 20001L ((Some "0b10110011101100"))
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 99L 2999L ((Some "0b11000001101"))
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 98765L 3001L None
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 1001L 10L None
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 998L 997L None
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 93L 5001L ((Some "0b100111110011"))
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 20001L 4999L None
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 54322L 2998L None
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 66L 66L ((Some "0b1000010"))
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 99998L 99999L ((Some "0b11000011010011110"))
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 1000L 20000L ((Some "0b10100100000100"))
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 3000L 100000L ((Some "0b1100100100101100"))
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 99998L 99997L None
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 100000L 54321L None
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 1000001L 100002L None
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 54323L 54320L None
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 100L 92L None
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 9999L 5001L None
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 5000L 998L None
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 123455L 12001L None
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 54323L 54323L ((Some "0b1101010000110011"))
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 11L 100L ((Some "0b111000"))
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 999L 1000L ((Some "0b1111101000"))
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 999L 1001L ((Some "0b1111101000"))
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 99998L 54320L None
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 54320L 3000L None
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 123455L 123456L ((Some "0b11110001001000000"))
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 5000L 2L None
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 1L 99998L ((Some "0b1100001101010000"))
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 123456L 123455L None
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 10000L 10000L ((Some "0b10011100010000"))
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 100L 789012L ((Some "0b1100000010100111100"))
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 98766L 1L None
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 10002L 10000L None
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 98765L 10000L None
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 99998L 9999L None
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 789012L 10000L None
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 123455L 123457L ((Some "0b11110001001000000"))
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 10000L 20001L ((Some "0b11101010011000"))
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 100L 1L None
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 789012L 789011L None
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 10001L 20000L ((Some "0b11101010011000"))
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 789011L 100000L None
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 10003L 10003L ((Some "0b10011100010011"))
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 1L 98765L ((Some "0b1100000011100111"))
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 123455L 100003L None
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 123455L 123455L ((Some "0b11110001000111111"))
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 123456L 789011L ((Some "0b1101111011000101010"))
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 789011L 1000000L ((Some "0b11011010011000101010"))
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 123456L 1000L None
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 20000L 9999L None
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 99999L 54321L None
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 98765L 98764L None
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 99999L 789012L ((Some "0b1101100100001011010"))
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 12000L 789012L ((Some "0b1100001110001111010"))
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 98764L 98765L ((Some "0b11000000111001100"))
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 123454L 123455L ((Some "0b11110001000111110"))
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 123456L 54321L None
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 98765L 100003L ((Some "0b11000010000111000"))
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 123457L 98766L None
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 98764L 10000L None
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 98762L 98763L ((Some "0b11000000111001010"))
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 1000L 100003L ((Some "0b1100010101000110"))
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 100L 98766L ((Some "0b1100000100011001"))
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 10002L 789011L ((Some "0b1100001100010010010"))
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 98763L 123455L ((Some "0b11011001000000101"))
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 123458L 98767L None
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 98764L 123456L ((Some "0b11011001000000110"))
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 10002L 20000L ((Some "0b11101010011001"))
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 123458L 1L None
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 98763L 98763L ((Some "0b11000000111001011"))
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 98764L 98764L ((Some "0b11000000111001100"))
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 3000L 99L None
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 10001L 2L None
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 100000L 789011L ((Some "0b1101100100001011010"))
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 11999L 789011L ((Some "0b1100001110001111001"))
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 1000L 123456L ((Some "0b1111001100010100"))
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 99999L 98765L None
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 123457L 123457L ((Some "0b11110001001000001"))
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 789011L 999999L ((Some "0b11011010011000101001"))
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 98766L 5000L None
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 98764L 9999L None
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 99999L 789011L ((Some "0b1101100100001011001"))
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 1000L 98767L ((Some "0b1100001011011100"))
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 98764L 20000L None
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 4999L 1L None
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 2L 123455L ((Some "0b1111000100100000"))
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 123456L 99998L None
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 20000L 54320L ((Some "0b1001000100101000"))
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 10001L 9999L None
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 789011L 12000L None
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 100L 20002L ((Some "0b10011101000011"))
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 12001L 789012L ((Some "0b1100001110001111010"))
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 1001L 1001L ((Some "0b1111101001"))
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 20001L 19999L None
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 20001L 100000L ((Some "0b1110101001100000"))
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 21L 6L None
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 98767L 98767L ((Some "0b11000000111001111"))
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 99999L 789013L ((Some "0b1101100100001011010"))
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 10002L 10002L ((Some "0b10011100010010"))
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 12001L 100003L ((Some "0b1101101011000010"))
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 5001L 5001L ((Some "0b1001110001001"))
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 10001L 10000L None
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 20002L 100000L ((Some "0b1110101001100001"))
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 99999L 1000L None
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 98765L 10002L None
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 123456L 999999L ((Some "0b10001001001001000000"))
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 4999L 20002L ((Some "0b11000011010100"))
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 1001L 100L None
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 1001L 1002L ((Some "0b1111101010"))
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 12000L 789011L ((Some "0b1100001110001111010"))
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 5001L 5000L None
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 101L 54321L ((Some "0b110101001001011"))
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 98764L 10002L None
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 98765L 1000L None
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 10002L 54321L ((Some "0b111110110100010"))
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 10000L 54321L ((Some "0b111110110100000"))
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 123456L 20000L None
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 20001L 98764L ((Some "0b1110011111110110"))
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 789013L 54320L None
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 19999L 5001L None
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 12000L 68L None
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 98766L 5L None
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 1002L 1003L ((Some "0b1111101010"))
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 99999L 123457L ((Some "0b11011010001110000"))
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 10003L 123456L ((Some "0b10000010010101010"))
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 10002L 98766L ((Some "0b1101010001110000"))
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 98764L 1001L None
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 5001L 99L None
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 98763L 98762L None
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 9999L 10000L ((Some "0b10011100010000"))
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 1000L 10002L ((Some "0b1010101111101"))
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 123454L 98765L None
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 10000L 100003L ((Some "0b1101011011011010"))
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 98764L 100L None
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 12000L 1001L None
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 1002L 98763L ((Some "0b1100001011011010"))
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 10001L 10002L ((Some "0b10011100010010"))
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 12001L 68L None
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 789013L 54319L None
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 123458L 99L None
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 4998L 19999L ((Some "0b11000011010010"))
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 5L 54321L ((Some "0b110101000011011"))
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 98765L 789012L ((Some "0b1101100010111110000"))
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 98763L 99998L ((Some "0b11000010000110100"))
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 98764L 99998L ((Some "0b11000010000110101"))
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 99998L 1002L None
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 1001L 123456L ((Some "0b1111001100010100"))
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 999999L 54321L None
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 789013L 789011L None
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 6L 2L None
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 123455L 54321L None
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 54320L 1000L None
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 10003L 54321L ((Some "0b111110110100010"))
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 20000L 3000L None
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 98762L 3000L None
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 54319L 3000L None
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 10000L 123455L ((Some "0b10000010010101000"))
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 1002L 1002L ((Some "0b1111101010"))
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 999L 9999L ((Some "0b1010101111011"))
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 98767L 98763L None
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 5L 98763L ((Some "0b1100000011101000"))
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 99L 98L None
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 5002L 98764L ((Some "0b1100101010101011"))
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 10000L 10002L ((Some "0b10011100010001"))
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 98764L 10001L None
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 20002L 20002L ((Some "0b100111000100010"))
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 10003L 5001L None
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 123454L 98764L None
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 10003L 10002L None
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 98766L 99L None
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 10002L 1000L None
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 10000L 54320L ((Some "0b111110110100000"))
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 1002L 1L None
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 98762L 98762L ((Some "0b11000000111001010"))
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 10002L 5000L None
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 123454L 123454L ((Some "0b11110001000111110"))
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 98766L 54320L None
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 5000L 99L None
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 54320L 98765L ((Some "0b10010101011111110"))
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 10003L 5002L None
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 98766L 10000L None
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 19999L 100003L ((Some "0b1110101001100001"))
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 789010L 789010L ((Some "0b11000000101000010010"))
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 98765L 5000L None
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 20002L 10002L None
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 1L 1002L ((Some "0b111110110"))
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 101L 20002L ((Some "0b10011101000100"))
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 1L 98763L ((Some "0b1100000011100110"))
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 100L 19999L ((Some "0b10011101000010"))
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 789013L 54318L None
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 98763L 99L None
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 98762L 10001L None
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 5002L 99L None
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 54321L 5000L None
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 68L 98762L ((Some "0b1100000100000111"))
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 100L 789010L ((Some "0b1100000010100111011"))
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 98762L 123455L ((Some "0b11011001000000100"))
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 100L 98765L ((Some "0b1100000100011000"))
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 1003L 1003L ((Some "0b1111101011"))
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 54318L 54318L ((Some "0b1101010000101110"))
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 5001L 100000L ((Some "0b1100110100010100"))
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 123458L 123458L ((Some "0b11110001001000010"))
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 789014L 100000L None
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 5003L 5002L None
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 789012L 9999L None
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 68L 98769L ((Some "0b1100000100001010"))
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 68L 67L None
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 9999L 789012L ((Some "0b1100001100010010010"))
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 5001L 12000L ((Some "0b10000100110100"))
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 10001L 54321L ((Some "0b111110110100001"))
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 20001L 3000L None
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 123457L 123456L None
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 999L 99999L ((Some "0b1100010101000011"))
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 10000L 11999L ((Some "0b10101011111000"))
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 67L 67L ((Some "0b1000011"))
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 1L 6L ((Some "0b100"))
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 98762L 9999L None
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 1L 5001L ((Some "0b100111000101"))
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 12000L 54320L ((Some "0b1000000110001000"))
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 10001L 789011L ((Some "0b1100001100010010010"))
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 2L 5L ((Some "0b100"))
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 54322L 98764L ((Some "0b10010101011111111"))
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 5001L 99999L ((Some "0b1100110100010100"))
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 5001L 123456L ((Some "0b1111101011100100"))
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 1000000L 67L None
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 5002L 100000L ((Some "0b1100110100010101"))
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 1002L 11999L ((Some "0b1100101100100"))
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 12000L 98767L ((Some "0b1101100001011000"))
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 123455L 123454L None
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 21L 99L ((Some "0b111100"))
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 98761L 100003L ((Some "0b11000010000110110"))
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 1000L 67L None
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 99998L 101L None
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 54322L 2L None
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 1000L 999L None
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 2L 5003L ((Some "0b100111000110"))
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 20001L 10002L None
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 123457L 5L None
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 5L 1003L ((Some "0b111111000"))
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 21L 7L None
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 100003L 54321L None
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 9999L 98762L ((Some "0b1101010001101100"))
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 789012L 1L None
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 54321L 1000001L ((Some "0b10000000101100111001"))
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 98769L 98769L ((Some "0b11000000111010001"))
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 98L 1L None
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 99999L 5L None
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 1000001L 1000002L ((Some "0b11110100001001000010"))
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 5003L 100000L ((Some "0b1100110100010110"))
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 54318L 10002L None
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 100L 789009L ((Some "0b1100000010100111010"))
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 123455L 5000L None
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 10001L 10004L ((Some "0b10011100010010"))
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 20001L 98769L ((Some "0b1110011111111001"))
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 123456L 101L None
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 10004L 99998L ((Some "0b1101011011011001"))
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 9999L 98763L ((Some "0b1101010001101101"))
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 20002L 1L None
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 9999L 54320L ((Some "0b111110110100000"))
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 9999L 10003L ((Some "0b10011100010001"))
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 12002L 68L None
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 123454L 100003L None
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 10003L 100001L ((Some "0b1101011011011010"))
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 100L 1001L ((Some "0b1000100110"))
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 54318L 54321L ((Some "0b1101010000110000"))
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 100L 20000L ((Some "0b10011101000010"))
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 20002L 20001L None
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 123454L 11999L None
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 123456L 3000L None
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 100003L 3000L None
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 1003L 1004L ((Some "0b1111101100"))
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 100004L 99998L None
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 1000L 1002L ((Some "0b1111101001"))
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 1L 20002L ((Some "0b10011100010010"))
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 1000L 99996L ((Some "0b1100010101000010"))
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 100003L 100002L None
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 68L 101L ((Some "0b1010100"))
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 1002L 2L None
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 9998L 10003L ((Some "0b10011100010000"))
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 789009L 98767L None
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 9998L 6L None
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 68L 789009L ((Some "0b1100000010100101010"))
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 10001L 11999L ((Some "0b10101011111000"))
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 12000L 12001L ((Some "0b10111011100000"))
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 1000002L 1000002L ((Some "0b11110100001001000010"))
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 1000001L 789013L None
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 123458L 123456L None
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 54321L 20001L None
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 54322L 99998L ((Some "0b10010110101101000"))
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 998L 20002L ((Some "0b10100100000100"))
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 789011L 54319L None
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 2L 4L ((Some "0b11"))
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 22L 20002L ((Some "0b10011100011100"))
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 98762L 123457L ((Some "0b11011001000000110"))
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 123454L 12000L None
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 98769L 10001L None
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 999999L 4999L None
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 54321L 20000L None
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 123456L 123457L ((Some "0b11110001001000000"))
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 100004L 20001L None
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 99996L 99999L ((Some "0b11000011010011110"))
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 20000L 10001L None
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 100001L 10004L None
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 789013L 20000L None
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 54323L 98764L ((Some "0b10010101100000000"))
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 123455L 123458L ((Some "0b11110001001000000"))
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 123457L 54321L None
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 10001L 123456L ((Some "0b10000010010101000"))
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 98765L 12000L None
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 54323L 5L None
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 123458L 123455L None
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 100002L 9999L None
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 99996L 100001L ((Some "0b11000011010011110"))
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 98L 999999L ((Some "0b1111010000101010000"))
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 789011L 101L None
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 100000L 100004L ((Some "0b11000011010100010"))
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 10001L 98L None
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 54319L 54319L ((Some "0b1101010000101111"))
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 54321L 99999L ((Some "0b10010110101101000"))
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 100003L 10002L None
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 10003L 67L None
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 998L 11999L ((Some "0b1100101100010"))
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 102L 9998L ((Some "0b1001110111010"))
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 1L 54320L ((Some "0b110101000011000"))
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 98766L 98761L None
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 100005L 1004L None
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 54321L 123455L ((Some "0b10101101100111000"))
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 98763L 10001L None
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 10004L 10004L ((Some "0b10011100010100"))
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 98766L 10004L None
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 123457L 101L None
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 789013L 20001L None
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 1003L 54320L ((Some "0b110110000001110"))
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 1003L 3001L ((Some "0b11111010010"))
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 4999L 789010L ((Some "0b1100000111011001100"))
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 1L 100003L ((Some "0b1100001101010010"))
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 98767L 98766L None
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 9998L 999L None
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 789010L 1000L None
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 100003L 2999L None
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 2L 54320L ((Some "0b110101000011001"))
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 3000L 20001L ((Some "0b10110011101100"))
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 10001L 99999L ((Some "0b1101011011011000"))
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 10002L 66L None
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 101L 20000L ((Some "0b10011101000010"))
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 98765L 1003L None
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 98766L 789013L ((Some "0b1101100010111110010"))
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 4999L 4999L ((Some "0b1001110000111"))
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 123457L 100001L None
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 54319L 101L None
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 54323L 98763L ((Some "0b10010101011111111"))
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 21L 5L None
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 123454L 54321L None
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 54322L 99997L ((Some "0b10010110101101000"))
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 789011L 1001L None
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 99999L 20002L None
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 5003L 5001L None
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 789015L 123455L None
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 10003L 2L None
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 5002L 5002L ((Some "0b1001110001010"))
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 789012L 11999L None
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 99996L 22L None
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 98763L 98764L ((Some "0b11000000111001100"))
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 54319L 789009L ((Some "0b1100110111100100000"))
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 1002L 1000L None
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 7L 999L ((Some "0b111110111"))
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 101L 123456L ((Some "0b1111000101010010"))
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 11999L 1002L None
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 12000L 9998L None
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 100L 4L None
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 20002L 98762L ((Some "0b1110011111110110"))
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 1004L 98764L ((Some "0b1100001011011100"))
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 1000002L 10003L None
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 54317L 54316L None
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 100004L 4998L None
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 21L 98765L ((Some "0b1100000011110001"))
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 9997L 10003L ((Some "0b10011100010000"))
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 1000L 98761L ((Some "0b1100001011011000"))
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 5000L 5001L ((Some "0b1001110001000"))
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 67L 1000000L ((Some "0b1111010000101000010"))
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 24L 98764L ((Some "0b1100000011110010"))
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 99996L 1000000L ((Some "0b10000110010001101110"))
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 54322L 123457L ((Some "0b10101101100111010"))
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 999999L 789012L None
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 3000L 100003L ((Some "0b1100100100101110"))
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 9999L 9998L None
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 98763L 5001L None
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 54319L 100001L ((Some "0b10010110101101000"))
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 789013L 5001L None
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 1L 99996L ((Some "0b1100001101001110"))
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 54320L 4998L None
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 99999L 102L None
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 5002L 1000L None
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 7L 7L ((Some "0b111"))
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 102L 12000L ((Some "0b1011110100011"))
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 98L 1000000L ((Some "0b1111010000101010001"))
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 99998L 10003L None
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 99998L 54319L None
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 100004L 1004L None
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 100001L 12000L None
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 1L 98766L ((Some "0b1100000011101000"))
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 20002L 5L None
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 123455L 100004L None
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 98770L 10001L None
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 99L 1000L ((Some "0b1000100110"))
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 123457L 20002L None
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 999L 20002L ((Some "0b10100100000100"))
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 19999L 20001L ((Some "0b100111000100000"))
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 99998L 123457L ((Some "0b11011010001110000"))
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 98L 98764L ((Some "0b1100000100010111"))
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 98765L 4998L None
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 123457L 98770L None
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 1000L 54318L ((Some "0b110110000001011"))
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 22L 101L ((Some "0b111110"))
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 123458L 10003L None
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 54320L 1000000L ((Some "0b10000000101100111000"))
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 100003L 100004L ((Some "0b11000011010100100"))
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 10003L 54315L ((Some "0b111110110011111"))
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 100L 54319L ((Some "0b110101001001010"))
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 67L 999999L ((Some "0b1111010000101000001"))
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 67L 999998L ((Some "0b1111010000101000000"))
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 98765L 10004L None
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 99999L 5001L None
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 12002L 12002L ((Some "0b10111011100010"))
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 99995L 1003L None
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 54320L 20001L None
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 10004L 5001L None
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 98L 123457L ((Some "0b1111000101010010"))
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 7L 6L None
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 54317L 2L None
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 123456L 9997L None
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 9998L 789010L ((Some "0b1100001100010010000"))
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 99999L 1000001L ((Some "0b10000110010001110000"))
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 99998L 20001L None
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 789009L 123458L None
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 97L 97L ((Some "0b1100001"))
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 1000002L 98766L None
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 4997L 19999L ((Some "0b11000011010010"))
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 11998L 12000L ((Some "0b10111011011111"))
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 1000L 123457L ((Some "0b1111001100010100"))
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 19999L 789012L ((Some "0b1100010110000011010"))
    printfn "ok 949 HEP_OK_TOKEN"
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
