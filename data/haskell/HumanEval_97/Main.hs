module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> Int -> Int -> Int -> IO ()
check c a b expected = do
  let result = multiplyUnitDigits a b
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 (148) (412) (16)
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 (19) (28) (72)
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 (2020) (1851) (0)
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 (14) ((-15)) (20)
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 (76) (67) (42)
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 (17) (27) (49)
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 (0) (1) (0)
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 (0) (0) (0)
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 ((-6)) ((-9)) (54)
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 ((-87)) (5) (35)
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 (39) (25) (45)
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 (1) (100) (0)
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 ((-15)) ((-12)) (10)
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 ((-5)) (9) (45)
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 ((-12)) ((-16)) (12)
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 (0) (8) (0)
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 (8) (0) (0)
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 (123) (321) (3)
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 ((-6)) ((-5)) (30)
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 ((-9)) (0) (0)
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 (8) (8) (64)
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 ((-87)) ((-87)) (49)
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 (123) ((-12)) (6)
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 (5) (25) (25)
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 (1) (0) (0)
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 (1) ((-16)) (6)
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 (125) (124) (20)
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 ((-6)) ((-4)) (24)
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 (123) (5) (15)
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 (8) ((-9)) (72)
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 (124) (100) (0)
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 ((-7)) ((-9)) (63)
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 ((-7)) ((-6)) (42)
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 (8) ((-16)) (48)
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 (8) ((-10)) (0)
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 (0) ((-7)) (0)
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 ((-15)) ((-6)) (30)
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 ((-86)) ((-87)) (42)
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 ((-15)) ((-7)) (35)
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 (0) ((-9)) (0)
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 (1) (1) (1)
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 (9) (25) (45)
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 (5) ((-5)) (25)
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 ((-12)) ((-12)) (4)
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 ((-8)) ((-9)) (72)
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 ((-5)) (8) (40)
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 (125) (125) (25)
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 ((-16)) (5) (30)
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 ((-11)) ((-12)) (2)
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 ((-4)) ((-4)) (16)
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 ((-12)) ((-13)) (6)
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 ((-86)) ((-86)) (36)
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 (124) (99) (36)
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 ((-4)) ((-5)) (20)
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 (5) (8) (40)
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 (123) (123) (9)
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 ((-9)) ((-9)) (81)
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 (5) (100) (0)
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 ((-5)) ((-4)) (20)
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 ((-16)) ((-16)) (36)
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 (100) (99) (0)
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 ((-15)) ((-15)) (25)
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 ((-87)) ((-86)) (42)
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 (8) ((-4)) (32)
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 (25) ((-9)) (45)
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 ((-15)) (8) (40)
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 ((-9)) ((-10)) (0)
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 (8) ((-8)) (64)
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 (0) ((-6)) (0)
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 (124) (124) (16)
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 ((-8)) ((-10)) (0)
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 (1) (6) (6)
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 ((-9)) ((-5)) (45)
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 ((-6)) ((-8)) (48)
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 (9) (9) (81)
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 ((-12)) (0) (0)
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 (9) (5) (45)
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 ((-5)) ((-5)) (25)
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 (100) (100) (0)
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 ((-86)) ((-12)) (12)
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 (123) ((-8)) (24)
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 (125) ((-6)) (30)
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 (124) (98) (32)
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 (5) ((-86)) (30)
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 ((-13)) ((-4)) (12)
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 ((-86)) (5) (30)
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 (123) ((-3)) (9)
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 ((-15)) ((-11)) (5)
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 (5) (5) (25)
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 (25) (8) (40)
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 ((-87)) (321) (7)
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 ((-86)) (100) (0)
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 (9) ((-16)) (54)
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 (5) (123) (15)
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 (9) ((-12)) (18)
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 ((-9)) (99) (81)
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 (124) ((-7)) (28)
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 (124) (8) (32)
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 (5) ((-15)) (25)
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 ((-17)) ((-16)) (42)
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 ((-5)) ((-3)) (15)
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 ((-17)) ((-87)) (49)
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 ((-17)) (1) (7)
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 (124) ((-8)) (32)
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 ((-8)) ((-86)) (48)
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 ((-10)) ((-10)) (0)
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 ((-17)) (3) (21)
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 (1234567890) (9876543210) (0)
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 ((-9876543210)) (1234567890) (0)
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 (1092387465) (2938475610) (0)
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 (246813579) ((-975312468)) (72)
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 ((-99)) ((-99)) (81)
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 ((-12345)) (6789) (45)
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 (987654) ((-123457)) (28)
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 ((-987654)) ((-123457)) (28)
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 (1234567890) (1234567890) (0)
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 (1092387465) (2938475609) (45)
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 (6789) (6789) (81)
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 (1234567890) (9876543211) (0)
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 (2938475610) (6789) (0)
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 ((-987654)) ((-987654)) (16)
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 (1092387465) (987654) (20)
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 ((-16)) ((-17)) (42)
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 (6787) (6788) (56)
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 (987655) ((-123457)) (35)
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 (2938475609) (3) (27)
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 ((-16)) ((-99)) (54)
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 ((-987655)) ((-987654)) (20)
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 (3) (2938475610) (0)
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 ((-17)) (2) (14)
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 ((-9876543210)) ((-987654)) (0)
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 (2) ((-123457)) (14)
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 (987654) (987654) (16)
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 ((-99)) ((-17)) (63)
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 (2938475611) (6789) (9)
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 ((-99)) (987654) (36)
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 ((-987655)) ((-99)) (45)
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 ((-17)) ((-17)) (49)
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 ((-975312468)) (1234567892) (16)
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 (2938475610) ((-975312468)) (0)
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 (2) ((-99)) (18)
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 (6790) (6789) (0)
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 (2938475610) (2938475609) (0)
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 ((-123457)) ((-17)) (49)
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 (3) (3) (9)
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 (3) ((-12345)) (15)
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 (6786) ((-10)) (0)
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 ((-16)) (6786) (36)
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 (3) (2938475609) (27)
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 (1234567891) (9876543210) (0)
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 (2938475610) ((-16)) (0)
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 (2938475609) ((-10)) (0)
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 ((-12345)) ((-12346)) (30)
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 (987654) ((-12347)) (28)
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 (6790) (6790) (0)
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 (2938475610) ((-12346)) (0)
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 (246813579) (2938475610) (0)
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 (2938475610) (2938475610) (0)
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 ((-10)) (6789) (0)
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 (6787) (6787) (49)
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 (9876543210) ((-99)) (0)
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 ((-12345)) (246813579) (45)
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 ((-975312468)) (6790) (0)
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 (1234567891) (9876543211) (1)
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 (6788) (6788) (64)
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 ((-10)) (6787) (0)
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 ((-99)) (3) (27)
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 (987653) (987653) (9)
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 (2938475610) (9876543210) (0)
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 (1234567892) ((-123457)) (14)
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 (1234567890) (1234567891) (0)
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 (987653) ((-12345)) (15)
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 (6788) (6787) (56)
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 (987654) ((-10)) (0)
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 ((-123457)) ((-123457)) (49)
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 ((-123457)) (2) (14)
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 (1092387466) (987654) (24)
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 ((-12345)) ((-12345)) (25)
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 (6787) (1092387466) (42)
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 ((-99)) (6790) (0)
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 (2938475609) (9876543209) (81)
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 ((-975312468)) (9876543209) (72)
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 ((-975312467)) (246813579) (63)
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 ((-975312468)) (6789) (72)
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 ((-9876543210)) ((-9876543210)) (0)
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 ((-975312468)) (6788) (64)
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 (9876543210) (9876543210) (0)
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 (246813579) ((-17)) (63)
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 (1092387465) (1234567892) (10)
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 ((-123458)) ((-123457)) (56)
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 (2) (3) (6)
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 ((-123457)) (1) (7)
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 (6787) ((-12346)) (42)
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 (6788) (9876543210) (0)
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 ((-975312468)) ((-975312468)) (64)
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 ((-99)) (1092387466) (54)
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 (9876543211) (2938475610) (0)
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 (2938475610) ((-10)) (0)
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 ((-99)) (1234567890) (0)
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 (6788) (987655) (40)
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 (1234567891) ((-975312468)) (8)
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 (9876543209) ((-17)) (63)
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 (6788) (3) (24)
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 ((-12347)) ((-123457)) (49)
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 ((-987655)) ((-123457)) (35)
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 (987653) (9876543209) (27)
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 (987655) (6789) (45)
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 (6790) (2938475610) (0)
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 ((-987655)) (987655) (25)
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 (2938475610) (9876543211) (0)
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 (6788) (9876543209) (72)
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 (9876543209) (6787) (63)
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 ((-975312468)) (246813579) (72)
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 (1092387466) (1092387466) (36)
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 (3) (4) (12)
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 (2938475611) ((-11)) (1)
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 (9876543211) (9876543210) (0)
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 (2938475609) (9876543210) (0)
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 (987654) (6789) (36)
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 (2938475611) (2938475611) (1)
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 (6788) ((-16)) (48)
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 ((-12346)) ((-12346)) (36)
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 (987653) (6789) (27)
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 (987654) ((-123458)) (32)
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 (1234567889) ((-987654)) (36)
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 ((-11)) ((-9876543210)) (0)
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 ((-99)) (9876543211) (9)
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 (1234567891) ((-12347)) (7)
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 (1234567892) ((-975312469)) (18)
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 (9876543209) (9876543209) (81)
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 ((-12346)) (6789) (54)
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 (987653) (6790) (0)
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 ((-987654)) ((-17)) (28)
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 (1234567891) (1234567891) (1)
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 ((-987656)) ((-123457)) (42)
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 ((-987655)) (6785) (25)
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 ((-975312467)) ((-9876543211)) (7)
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 (1234567889) (1234567889) (81)
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 ((-987657)) (246813579) (63)
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 ((-975312469)) (3) (27)
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 (1234567891) ((-16)) (6)
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 (1092387465) ((-987654)) (20)
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 ((-987657)) (1234567890) (0)
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 (6787) (2938475610) (0)
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 ((-17)) (6787) (49)
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 ((-12345)) (6788) (40)
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 (1234567891) ((-123458)) (8)
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 (2938475609) (9876543211) (9)
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 (987654) (6788) (32)
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 (2938475609) (4) (36)
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 (6785) (6785) (25)
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 (9876543211) ((-17)) (7)
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 ((-123457)) (1234567893) (21)
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 ((-9876543211)) (6789) (9)
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 (4) (3) (12)
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 ((-11)) (1092387466) (6)
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 ((-12347)) (6790) (0)
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 (9876543209) (1092387466) (54)
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 (6788) ((-123457)) (56)
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 (1234567892) ((-975312470)) (0)
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 ((-123458)) ((-123458)) (64)
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 (1234567890) ((-987655)) (0)
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 (1092387465) (4) (20)
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 (6785) (6788) (40)
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 (987653) ((-123457)) (21)
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 ((-12346)) (9876543209) (54)
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 (1234567892) (9876543210) (0)
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 ((-99)) ((-987655)) (45)
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 (6786) (9876543211) (6)
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 ((-18)) ((-17)) (56)
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 ((-975312470)) ((-975312470)) (0)
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 (1234567891) ((-99)) (9)
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 ((-123458)) ((-123459)) (72)
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 (6786) (6786) (36)
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 (1234567891) (1234567890) (0)
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 ((-12347)) ((-12346)) (42)
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 ((-12345)) (9876543211) (5)
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 (1092387466) ((-16)) (36)
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 ((-9)) ((-987654)) (36)
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 ((-987653)) ((-987653)) (9)
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 (2938475609) (6789) (81)
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 (246813579) (246813579) (81)
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 ((-987655)) (1234567892) (10)
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 (6788) (246813579) (72)
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 (2938475611) (6787) (7)
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 (6790) ((-12345)) (0)
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 ((-975312467)) ((-9876543212)) (14)
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 (2938475610) (2938475611) (0)
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 ((-123459)) ((-123459)) (81)
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 ((-975312469)) ((-975312470)) (0)
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 ((-9876543211)) ((-9876543211)) (1)
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 (987655) ((-99)) (45)
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 (9876543211) (9876543211) (1)
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 ((-18)) ((-19)) (72)
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 (9876543210) (9876543209) (0)
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 (1234567892) (1234567892) (4)
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 ((-18)) ((-987654)) (32)
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 (6786) (1092387466) (36)
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 ((-987656)) ((-987656)) (36)
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 (1234567892) (1234567891) (2)
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 (6789) ((-975312468)) (72)
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 ((-9)) ((-987655)) (45)
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 (2938475611) (1234567890) (0)
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 ((-987657)) (2938475609) (63)
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 (1234567892) (2) (4)
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 ((-123459)) (2938475610) (0)
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 ((-18)) (2938475610) (0)
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 (6789) (6788) (72)
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 (1234567891) ((-12346)) (6)
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 (1092387466) (5) (30)
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 (5) ((-975312469)) (45)
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 ((-12344)) ((-12344)) (16)
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 (6789) ((-12347)) (63)
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 ((-16)) (6789) (54)
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 (9876543212) (9876543211) (2)
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 (1234567892) (1092387466) (12)
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 ((-12344)) ((-12345)) (20)
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 (6785) (6787) (35)
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 ((-9876543209)) ((-9876543210)) (0)
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 ((-9876543211)) ((-975312470)) (0)
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 (9876543211) (9876543208) (8)
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 ((-9876543210)) ((-18)) (0)
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 (1234567890) (1092387465) (0)
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 (2938475610) (6788) (0)
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 ((-11)) ((-987656)) (6)
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 (6786) (6785) (30)
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 ((-18)) ((-18)) (64)
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 (1092387466) ((-17)) (42)
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 (6787) (2) (14)
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 (1234567893) ((-123458)) (24)
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 (2938475612) ((-17)) (14)
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 ((-123459)) ((-99)) (81)
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 (246813579) ((-16)) (54)
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 (2938475610) ((-9)) (0)
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 ((-12345)) ((-123458)) (40)
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 ((-11)) ((-11)) (1)
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 (2938475611) (2938475609) (9)
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 (1) (6790) (0)
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 (1092387466) (6788) (48)
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 (6789) (9876543209) (81)
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 (6786) (6787) (42)
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 (3) ((-12344)) (12)
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 (3) (6789) (27)
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 (5) (1234567890) (0)
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 ((-9876543212)) ((-9876543212)) (4)
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 (9876543211) (3) (3)
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 (2938475609) ((-123457)) (63)
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 (9876543212) (9876543210) (0)
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 ((-12347)) ((-17)) (49)
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 ((-9876543211)) ((-9876543210)) (0)
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 (1234567893) (6786) (18)
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 (6790) (987654) (0)
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 ((-123457)) ((-12344)) (28)
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 (6790) ((-975312470)) (0)
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 (246813579) (9876543209) (81)
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 ((-975312468)) (9876543210) (0)
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 (1234567891) ((-12345)) (5)
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 ((-52)) (1234567889) (18)
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 (1092387465) (1234567891) (5)
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 ((-12347)) (1234567893) (21)
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 (2) (2) (4)
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 ((-12346)) (1092387465) (30)
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 (6791) (6790) (0)
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 (9876543209) ((-12346)) (54)
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 (1234567890) ((-12346)) (0)
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 ((-16)) ((-12346)) (36)
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 ((-987654)) ((-99)) (36)
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 (2938475612) (3) (6)
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 ((-12344)) (6787) (28)
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 ((-123458)) (6789) (72)
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 ((-99)) ((-12345)) (45)
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 (9876543210) (2938475610) (0)
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 ((-16)) (9876543210) (0)
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 ((-10)) (3) (0)
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 ((-987655)) ((-10)) (0)
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 ((-12346)) ((-9)) (54)
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 (9876543210) ((-18)) (0)
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 ((-12346)) ((-8)) (48)
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 (2938475611) ((-10)) (0)
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 ((-12344)) ((-123457)) (28)
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 (9876543209) ((-99)) (81)
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 ((-99)) (1234567891) (9)
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 (1234567889) ((-12344)) (36)
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 (0) (246813579) (0)
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 ((-975312470)) (2938475611) (0)
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 (6789) (2) (18)
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 ((-9)) (6787) (63)
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 (6786) (75) (30)
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 (0) (987654) (0)
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 (6785) ((-975312468)) (40)
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 ((-99)) ((-11)) (9)
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 ((-10)) ((-12344)) (0)
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 (2938475611) ((-18)) (8)
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 ((-9876543209)) ((-9876543211)) (9)
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 (2938475612) (9876543212) (4)
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 (987655) (987654) (20)
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 (6791) ((-975312468)) (8)
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 (9876543213) (9876543211) (3)
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 (9876543213) ((-12347)) (21)
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 (246813579) ((-975312470)) (0)
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 ((-9)) (3) (27)
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 ((-9)) (246813579) (81)
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 ((-987656)) (2938475611) (6)
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 (9876543208) ((-17)) (56)
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 (2) ((-10)) (0)
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 (6787) ((-10)) (0)
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 ((-12346)) (987654) (24)
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 (4) (5) (20)
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 (9876543208) (9876543208) (64)
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 (9876543211) ((-16)) (6)
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 (6788) (6790) (0)
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 ((-9)) ((-9876543210)) (0)
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 ((-11)) (9876543209) (9)
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 ((-16)) ((-18)) (48)
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 (6789) ((-123457)) (63)
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 ((-975312467)) ((-9)) (63)
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 (9876543209) (1234567891) (9)
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 ((-9876543211)) (2) (2)
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 (1234567889) (1234567891) (9)
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 (9876543207) (9876543207) (49)
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 (2938475611) ((-12)) (2)
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 ((-987656)) (3) (18)
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 ((-975312469)) (6788) (72)
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 (9876543207) (6788) (56)
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 ((-12347)) ((-11)) (7)
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 (2938475608) (6790) (0)
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 (6787) (2938475612) (14)
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 (2938475612) (2938475611) (2)
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 (1234567893) (1092387466) (18)
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 ((-10)) (1) (0)
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 (987653) (2938475610) (0)
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 (2938475612) (1) (2)
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 (987653) ((-987655)) (15)
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 (4) ((-12345)) (20)
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 (987655) ((-100)) (0)
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 (987653) ((-12347)) (21)
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 (6788) (9876543213) (24)
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 (6788) ((-18)) (64)
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 ((-975312469)) ((-9876543212)) (18)
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 ((-123458)) (6786) (48)
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 ((-987656)) (1) (6)
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 (6788) (6789) (72)
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 (6785) (6786) (30)
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 ((-987653)) ((-9876543212)) (6)
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 ((-9876543211)) ((-12345)) (5)
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 ((-19)) (6790) (0)
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 ((-975312470)) ((-99)) (0)
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 ((-9876543209)) ((-9876543209)) (81)
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 (987655) ((-9876543212)) (10)
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 (6787) ((-18)) (56)
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 ((-12347)) ((-12347)) (49)
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 ((-16)) (6788) (48)
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 ((-987653)) ((-99)) (27)
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 ((-16)) (246813579) (54)
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 (6790) (9876543210) (0)
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 (6786) (6788) (48)
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 ((-975312470)) ((-975312469)) (0)
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 (987655) ((-10)) (0)
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 (1234567889) ((-12346)) (54)
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 (9876543213) (1234567891) (3)
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 (1092387466) (4) (24)
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 (1092387464) (1092387464) (16)
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 (9876543210) ((-123457)) (0)
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 ((-12344)) ((-10)) (0)
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 (987653) ((-16)) (18)
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 ((-975312469)) ((-975312468)) (72)
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 ((-975312469)) (1092387464) (36)
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 (2938475611) (2938475613) (3)
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 (9876543208) (3) (24)
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 (3) (1234567890) (0)
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 ((-8)) ((-8)) (64)
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 ((-987655)) (1234567891) (5)
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 ((-10)) ((-987656)) (0)
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 (1234567891) ((-17)) (7)
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 ((-9)) ((-8)) (72)
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 (9876543212) ((-11)) (2)
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 ((-9876543211)) (1234567890) (0)
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 (9876543209) (2938475611) (9)
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 (2938475613) (9876543209) (27)
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 (6788) ((-987656)) (48)
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 (1234567889) (6787) (63)
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 ((-987654)) ((-123458)) (32)
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 ((-12348)) ((-12347)) (56)
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 ((-987655)) ((-987655)) (25)
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 (987655) (4) (20)
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 ((-12347)) (9876543211) (7)
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 (9876543210) (3) (0)
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 (6785) ((-8)) (40)
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 ((-15)) ((-987657)) (35)
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 ((-12348)) ((-16)) (48)
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 (987653) ((-8)) (24)
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 ((-12345)) (1234567891) (5)
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 (246813578) ((-987657)) (56)
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 (6788) (2938475610) (0)
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 (987655) (5) (25)
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 ((-19)) (2938475610) (0)
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 ((-17)) ((-12)) (14)
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 (1234567889) (2938475610) (0)
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 (2938475612) (1092387466) (12)
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 (9876543208) (9876543207) (56)
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 (2938475612) (2938475612) (4)
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 ((-12)) (6789) (18)
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 ((-975312469)) (2) (18)
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 (6790) ((-9)) (0)
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 ((-123458)) (2938475609) (72)
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 ((-18)) (3) (24)
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 (5) ((-9876543209)) (45)
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 ((-100)) ((-9)) (0)
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 ((-987654)) ((-975312468)) (32)
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 ((-975312469)) (4) (36)
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 (1234567893) ((-12347)) (21)
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 (1234567893) (6789) (27)
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 (2) (1) (2)
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 ((-987656)) ((-11)) (6)
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 ((-9876543211)) (9876543210) (0)
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 (9876543213) (6788) (24)
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 ((-99)) (6785) (45)
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 ((-16)) ((-123457)) (42)
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 (1234567890) ((-11)) (0)
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 (1092387464) ((-100)) (0)
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 (246813578) ((-10)) (0)
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 ((-10)) ((-11)) (0)
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 (9876543208) ((-975312469)) (72)
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 (6788) (1234567891) (8)
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 ((-17)) (4) (28)
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 (1234567891) ((-975312469)) (9)
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 (6789) ((-975312470)) (0)
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 ((-12348)) (6788) (64)
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 (1092387465) ((-975312470)) (0)
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 ((-9876543212)) ((-9876543211)) (2)
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 (4) (9876543210) (0)
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 (3) (2) (6)
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 (4) (4) (16)
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 (0) (3) (0)
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 (6785) ((-987654)) (20)
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 (1092387465) ((-17)) (35)
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 ((-987657)) ((-987657)) (49)
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 ((-12344)) ((-9876543212)) (8)
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 (6789) ((-9876543211)) (9)
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 (1092387465) (1092387465) (25)
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 ((-9876543209)) (2938475611) (9)
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 ((-987656)) ((-19)) (54)
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 ((-987656)) ((-12345)) (30)
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 (6784) ((-987654)) (16)
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 (3) (6788) (24)
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 (9876543209) (4) (36)
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 ((-987653)) (2938475613) (9)
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 (6786) ((-975312468)) (48)
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 (1234567890) (1234567892) (0)
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 ((-9)) (9876543212) (18)
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 (6789) (3) (27)
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 ((-52)) ((-99)) (18)
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 (1092387466) (1092387465) (30)
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 (987655) (987655) (25)
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 (4) (6791) (4)
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 ((-19)) ((-19)) (81)
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 (987655) (6) (30)
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 ((-15)) (3) (15)
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 ((-12347)) (2) (14)
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 ((-123459)) (5) (45)
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 (2938475611) (987654) (4)
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 ((-975312469)) ((-987653)) (27)
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 ((-975312471)) (6787) (7)
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 ((-12344)) ((-12346)) (24)
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 ((-9876543209)) (2938475610) (0)
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 (2938475611) (1092387466) (6)
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 ((-12)) ((-11)) (2)
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 (9876543210) ((-987657)) (0)
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 ((-9876543211)) ((-10)) (0)
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 ((-15)) (2938475613) (15)
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 (1) ((-99)) (9)
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 (1234567892) (4) (8)
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 ((-17)) ((-99)) (63)
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 ((-987653)) ((-51)) (3)
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 (1234567891) ((-11)) (1)
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 ((-975312467)) ((-8)) (56)
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 ((-975312467)) ((-12345)) (35)
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 (5) ((-16)) (30)
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 (6784) ((-987653)) (12)
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 (9876543214) (6788) (32)
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 ((-7)) ((-8)) (56)
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 ((-12)) (246813579) (18)
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 (2938475612) (6785) (10)
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 (5) (0) (0)
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 (0) (5) (0)
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 (5) (7) (35)
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 (56789) (126) (54)
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 (0) (15) (0)
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 (25) (0) (0)
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 ((-1)) (0) (0)
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 (0) ((-1)) (0)
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 ((-1)) ((-1)) (1)
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 ((-12345)) (2938475610) (0)
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 ((-975312468)) (1234567890) (0)
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 (1234567890) (1092387466) (0)
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 (246813579) (987654) (36)
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 ((-975312468)) (1234567889) (72)
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 ((-9876543210)) (1234567891) (0)
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 (6788) ((-99)) (72)
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 (3) (1092387465) (15)
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 (2938475610) ((-12345)) (0)
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 (987654) (2938475610) (0)
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 (246813579) ((-975312469)) (81)
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 (246813579) (2938475611) (9)
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 (246813579) ((-123457)) (63)
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 ((-12345)) (2938475611) (5)
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 (1234567890) ((-10)) (0)
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 (2) (1234567891) (2)
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 ((-975312468)) (1092387466) (48)
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 (6788) (1234567890) (0)
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 (246813580) (246813579) (0)
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 (3) ((-10)) (0)
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 ((-975312469)) (6789) (81)
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 (246813579) ((-10)) (0)
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 ((-11)) ((-10)) (0)
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 ((-11)) ((-9)) (9)
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 ((-975312469)) ((-975312469)) (81)
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 (2) (1092387465) (10)
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 (1092387465) (2) (10)
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 (6788) (1234567892) (16)
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 (6788) (1234567893) (24)
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 ((-12345)) ((-98)) (40)
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 ((-975312469)) (1234567893) (27)
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 ((-17)) ((-9)) (63)
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 ((-11)) ((-8)) (8)
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 (246813580) ((-975312470)) (0)
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 (1092387466) (1092387464) (24)
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 (6788) ((-975312471)) (8)
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 ((-12)) ((-8)) (16)
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 (1092387466) (2) (12)
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 (1092387466) ((-11)) (6)
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 (1092387465) (1092387466) (30)
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 ((-100)) (1092387466) (0)
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 (246813579) (4) (36)
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 (6789) (2938475611) (9)
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 ((-12344)) ((-17)) (28)
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 (2) (1092387464) (8)
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 (1092387466) ((-123457)) (42)
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 ((-975312468)) (2938475611) (8)
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 (1234567889) (1234567890) (0)
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 ((-8)) (246813579) (72)
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 ((-10)) ((-12345)) (0)
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 ((-12)) ((-975312468)) (16)
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 ((-10)) ((-123457)) (0)
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 ((-98)) (246813580) (0)
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 ((-12345)) (1092387466) (30)
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 ((-10)) ((-8)) (0)
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 ((-12)) (246813580) (0)
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 (1234567889) (1092387464) (36)
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 ((-12)) (1092387465) (10)
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 (246813580) (1234567888) (0)
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 ((-975312471)) (9876543210) (0)
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 (2938475611) (6788) (8)
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 ((-123457)) (1234567888) (56)
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 ((-975312470)) ((-123457)) (0)
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 ((-11)) (9876543210) (0)
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 ((-10)) ((-975312470)) (0)
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 ((-975312469)) (246813579) (81)
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 (6787) (1234567891) (7)
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 (1234567889) ((-10)) (0)
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 (1234567890) (246813580) (0)
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 ((-8)) (4) (32)
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 ((-975312471)) (246813579) (9)
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 ((-100)) (1234567890) (0)
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 ((-12346)) (1092387466) (36)
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 (987654) (1234567893) (12)
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 ((-8)) (246813580) (0)
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 ((-975312468)) ((-975312469)) (72)
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 (1234567889) (246813580) (0)
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 (1234567892) (1234567893) (6)
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 ((-9876543209)) (1234567891) (9)
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 (1234567891) ((-12344)) (4)
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 ((-10)) (2) (0)
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 (1) (2) (2)
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 ((-12345)) ((-12344)) (20)
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 (1234567892) ((-9)) (18)
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 (1234567890) (1092387464) (0)
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 ((-7)) (4) (28)
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 ((-98)) ((-975312470)) (0)
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 ((-123457)) (1234567891) (7)
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 ((-975312471)) (246813578) (8)
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 (246813579) (1234567891) (9)
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 ((-17)) ((-7)) (49)
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 ((-98)) ((-7)) (56)
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 (1234567888) (1234567888) (64)
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 (246813580) ((-123457)) (0)
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 (2938475611) (3) (3)
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 ((-17)) (2938475611) (7)
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 (1) (1092387466) (6)
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 (987654) (2938475611) (4)
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 ((-975312471)) (1234567890) (0)
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 (1092387465) (1092387467) (35)
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 ((-12345)) (2938475609) (45)
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 ((-975312469)) ((-12346)) (54)
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 (6789) ((-98)) (72)
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 ((-8)) (1) (8)
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 (6788) ((-17)) (56)
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 (1234567893) (2938475610) (0)
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 ((-12)) (1234567890) (0)
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 ((-12)) ((-975312469)) (18)
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 ((-9876543210)) ((-123458)) (0)
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 (1234567888) (1234567890) (0)
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 (1234567894) ((-8)) (32)
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 (2938475609) (2938475609) (81)
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 (4) ((-10)) (0)
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 (6789) (1234567889) (81)
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 ((-6)) (4) (24)
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 ((-123458)) ((-10)) (0)
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 ((-9876543210)) (1234567888) (0)
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 ((-975312469)) ((-7)) (63)
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 ((-99)) ((-123457)) (63)
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 (6790) (6788) (0)
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 ((-975312471)) (1234567892) (2)
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 (246813578) (3) (24)
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 (246813579) ((-975312472)) (18)
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 ((-7)) ((-12345)) (35)
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 ((-9)) ((-975312471)) (9)
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 (246813579) (6789) (81)
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 ((-16)) (3) (18)
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 ((-975312470)) (6787) (0)
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 ((-123456)) (1234567888) (48)
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 ((-101)) (1234567890) (0)
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 ((-12)) (1234567888) (16)
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 ((-975312470)) ((-975312471)) (0)
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 (1234567892) ((-975312471)) (2)
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 ((-123457)) (2938475609) (63)
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 (987654) ((-12346)) (24)
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 (6789) ((-12344)) (36)
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 (1234567894) (1234567894) (16)
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 (4) (2) (8)
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 (246813582) (246813582) (4)
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 (1092387467) (1092387466) (42)
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 ((-98)) ((-98)) (64)
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 (1092387464) (6791) (4)
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 ((-123456)) (31) (6)
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 ((-9876543209)) ((-123458)) (72)
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 ((-97)) ((-975312470)) (0)
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 ((-123456)) ((-11)) (6)
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 (6787) ((-97)) (49)
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 ((-10)) ((-9)) (0)
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 ((-100)) (1092387464) (0)
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 ((-11)) ((-12346)) (6)
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 (1092387467) (2938475609) (63)
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 ((-9876543211)) ((-100)) (0)
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 ((-12)) ((-123458)) (16)
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 (1234567889) ((-8)) (72)
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 ((-12)) ((-12346)) (12)
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 (1092387464) ((-9876543211)) (4)
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 ((-123458)) ((-975312470)) (0)
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 ((-9)) ((-9876543209)) (81)
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 (1234567893) (1234567891) (3)
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 (1234567891) ((-987654)) (4)
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 ((-975312469)) ((-123458)) (72)
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 (6787) ((-975312468)) (56)
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 ((-975312471)) ((-975312471)) (1)
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 (246813578) (1092387466) (48)
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 (6791) (6791) (1)
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 ((-975312470)) (246813582) (0)
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 (6788) (1234567889) (72)
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 (1234567894) (1234567895) (20)
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 ((-123456)) ((-123457)) (42)
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 ((-123457)) ((-123458)) (56)
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 ((-123456)) ((-12344)) (24)
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 (246813580) (246813580) (0)
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 (1) ((-123457)) (7)
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 ((-8)) ((-123457)) (56)
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 (1092387466) (246813580) (0)
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 ((-9876543211)) (31) (1)
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 ((-13)) ((-13)) (9)
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 ((-7)) ((-123457)) (49)
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 ((-7)) (1092387466) (42)
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 (1234567895) (1234567890) (0)
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 ((-987654)) (2) (8)
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 (2938475610) (1234567891) (0)
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 ((-12344)) ((-975312469)) (36)
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 (1234567889) ((-975312468)) (72)
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 ((-123456)) ((-12346)) (36)
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 (246813581) (246813580) (0)
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 (1092387465) (1092387463) (15)
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 ((-9876543210)) ((-123457)) (0)
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 (246813578) ((-975312470)) (0)
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 ((-101)) ((-101)) (1)
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 (1234567892) (6791) (2)
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 ((-12)) ((-100)) (0)
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 ((-987654)) ((-975312470)) (0)
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 ((-12344)) (1234567893) (12)
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 (246813578) (246813579) (72)
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 ((-975312471)) ((-975312470)) (0)
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 (9876543210) ((-12344)) (0)
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 ((-11)) (6789) (9)
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 (246813579) (1234567888) (72)
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 ((-975312472)) ((-13)) (6)
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 ((-7)) (1092387465) (35)
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 (1234567891) (1234567892) (2)
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 ((-8)) ((-12346)) (48)
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 ((-98)) ((-12345)) (40)
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 (2938475609) ((-12344)) (36)
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 ((-8)) (1234567888) (64)
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 (1234567895) ((-975312470)) (0)
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 ((-975312468)) ((-11)) (8)
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 (4) (1092387462) (8)
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 ((-99)) ((-9)) (81)
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 (1234567888) ((-10)) (0)
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 (6791) (1234567895) (5)
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 ((-9)) ((-11)) (9)
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 ((-975312472)) ((-9)) (18)
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 ((-975312469)) ((-97)) (63)
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 (1234567894) (1234567893) (12)
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 ((-9876543211)) (1234567892) (2)
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 ((-97)) ((-123457)) (49)
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 ((-97)) (1092387465) (35)
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 ((-6)) ((-98)) (48)
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 (1092387463) (1234567891) (3)
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 (246813578) ((-975312471)) (8)
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 (9876543210) ((-12346)) (0)
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 (246813579) ((-8)) (72)
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 (246813583) (246813582) (6)
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 (6789) ((-12345)) (45)
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 (4) ((-123457)) (28)
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 (246813579) (987653) (27)
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 (246813578) ((-8)) (64)
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 (1092387468) (1092387468) (64)
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 ((-17)) (1234567890) (0)
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 (6790) (1234567889) (0)
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 (6788) (2938475611) (8)
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 (3) ((-99)) (27)
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 (246813579) ((-12)) (18)
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 ((-975312470)) ((-123456)) (0)
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 ((-975312472)) ((-12345)) (10)
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 (1234567894) ((-975312470)) (0)
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 (31) (246813578) (8)
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 ((-7)) ((-12344)) (28)
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 (246813578) (246813578) (64)
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 (1) (1234567892) (2)
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 (6790) (6791) (0)
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 (6789) (246813582) (18)
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 ((-7)) ((-7)) (49)
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 (987653) (1234567891) (3)
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 ((-8)) ((-12345)) (40)
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 (31) (987654) (4)
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 ((-975312468)) ((-12346)) (48)
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 (31) (2) (2)
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 (1234567895) (246813580) (0)
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 (1234567895) (1234567895) (25)
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 ((-9876543210)) ((-9876543211)) (0)
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 ((-975312471)) (6790) (0)
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 (1092387465) ((-975312472)) (10)
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 ((-9)) (1092387464) (36)
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 ((-987655)) (2) (10)
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 ((-98)) ((-123457)) (56)
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 (6789) (6791) (9)
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 ((-12344)) (246813582) (8)
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 ((-12346)) (1092387464) (24)
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 ((-101)) ((-100)) (0)
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 (987654) ((-8)) (32)
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 (1092387467) (246813579) (63)
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 (1092387463) (1092387463) (9)
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 (1092387464) ((-975312471)) (4)
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 (6792) (6791) (2)
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 ((-98)) ((-99)) (72)
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 (2938475610) ((-12344)) (0)
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 (6792) (2) (4)
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 (1234567890) (2938475610) (0)
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 (1) (1234567889) (9)
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 (1234567889) ((-975312469)) (81)
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 (246813579) (5) (45)
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 (987654) (2938475612) (8)
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 (6791) (6789) (9)
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 (1234567893) ((-123457)) (21)
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 ((-12)) (1092387467) (14)
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 (1092387463) (246813580) (0)
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 (246813580) ((-975312468)) (0)
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 ((-12)) ((-99)) (18)
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 ((-10)) (6790) (0)
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 (6788) (246813582) (16)
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 (6792) (1234567892) (4)
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 ((-17)) (1234567888) (56)
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 ((-6)) ((-12344)) (24)
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 (32) (31) (2)
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 ((-12345)) (1092387464) (20)
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 (1092387464) (246813583) (12)
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 (32) (1234567895) (10)
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 (1092387468) (3) (24)
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 ((-10)) (5) (0)
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 (9876543210) ((-12345)) (0)
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 ((-7)) (1092387463) (21)
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 (31) (1234567890) (0)
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 ((-123456)) (6791) (6)
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 (1234567891) (246813581) (1)
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 (9876543209) (9876543210) (0)
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 (1234567892) (1234567896) (12)
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 ((-12344)) (2938475609) (36)
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 ((-101)) ((-975312468)) (8)
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 (6792) (246813581) (2)
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 (1234567888) ((-975312470)) (0)
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 ((-9876543211)) (246813579) (9)
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 ((-123457)) ((-12345)) (35)
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 ((-101)) ((-98)) (8)
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 (1234567893) (6791) (3)
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 (1234567891) ((-9876543209)) (9)
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 ((-123456)) (9876543210) (0)
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 ((-123458)) (1092387467) (56)
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 ((-9)) (1234567888) (72)
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 ((-12346)) (1234567895) (30)
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 ((-123456)) ((-123456)) (36)
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 (3) (246813580) (0)
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 ((-99)) ((-98)) (72)
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 ((-975312472)) ((-975312472)) (4)
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 ((-12)) ((-9876543209)) (18)
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 ((-12346)) ((-975312469)) (54)
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 (5) ((-123457)) (35)
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 (1092387463) (1234567889) (27)
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 ((-975312468)) ((-123458)) (64)
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 (1234567888) ((-16)) (48)
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 ((-9876543210)) (4) (0)
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 (2938475611) (1234567889) (9)
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 (3) (1092387464) (12)
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 ((-975312469)) (1234567895) (45)
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 (1234567891) (1092387465) (5)
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 ((-12344)) (6790) (0)
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 ((-99)) ((-12346)) (54)
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 (9876543209) ((-7)) (63)
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 ((-10)) (246813579) (0)
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 ((-9)) (6789) (81)
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 (2938475610) ((-123458)) (0)
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 ((-12344)) ((-11)) (4)
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 (1234567888) ((-11)) (8)
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 (1) ((-13)) (3)
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 (1234567893) (1234567892) (6)
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 ((-11)) ((-975312472)) (2)
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 (1234567896) (987654) (24)
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 (987653) ((-101)) (3)
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 ((-11)) ((-123457)) (7)
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 (2938475611) ((-100)) (0)
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 ((-123458)) ((-12)) (16)
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 (2938475609) ((-975312469)) (81)
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 ((-123455)) (1234567888) (40)
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 (9876543209) ((-12345)) (45)
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 ((-123456)) (1234567893) (18)
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 ((-9)) (6) (54)
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 ((-12)) (246813578) (16)
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 (6787) (246813579) (63)
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 ((-11)) ((-12345)) (5)
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 (6792) (2938475609) (18)
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 ((-12)) (1234567891) (2)
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 ((-16)) ((-123455)) (30)
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 (1092387468) ((-97)) (56)
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 ((-14)) ((-14)) (16)
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 (9876543210) (246813582) (0)
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 (2938475609) (1092387464) (36)
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 ((-97)) (4) (28)
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 ((-97)) (6788) (56)
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 (246813582) ((-99)) (18)
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 (2938475609) (2938475610) (0)
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 ((-987654)) (246813580) (0)
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 ((-101)) (6791) (1)
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 (1092387465) (1234567895) (25)
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 (1092387465) (1234567890) (0)
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 (1234567892) (6792) (4)
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 ((-975312467)) (1234567889) (63)
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 (1092387463) ((-9)) (27)
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 (6792) (6792) (4)
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 ((-9876543209)) ((-8)) (72)
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 (246813578) (246813580) (0)
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 ((-975312471)) (246813583) (3)
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 (4) (1092387467) (28)
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 (6789) ((-9)) (81)
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 ((-12)) (1092387466) (12)
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 (5) (1234567891) (5)
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 ((-9)) (1092387468) (72)
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 (246813578) (32) (16)
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 ((-123457)) ((-123456)) (42)
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 (3) ((-16)) (18)
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 (1092387463) (1092387464) (12)
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 (9876543209) (1234567893) (27)
  putStrLn "ok 974 HEP_OK_TOKEN"
  check 975 (246813581) ((-11)) (1)
  putStrLn "ok 975 HEP_OK_TOKEN"

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  chunk0000
  chunk0001
  chunk0002
  chunk0003
  chunk0004
  chunk0005
  chunk0006
  chunk0007
  chunk0008
  chunk0009
  chunk0010
  chunk0011
  chunk0012
  chunk0013
  chunk0014
  chunk0015
  chunk0016
  chunk0017
  chunk0018
  chunk0019
  putStrLn "OK"
