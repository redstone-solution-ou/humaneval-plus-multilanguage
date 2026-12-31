module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> Int -> Int -> Either Int String -> IO ()
check c n m expected = do
  let result = roundedAvg n m
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 (1) (5) (Right "0b11")
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 (7) (13) (Right "0b1010")
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 (964) (977) (Right "0b1111001010")
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 (996) (997) (Right "0b1111100100")
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 (560) (851) (Right "0b1011000010")
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 (185) (546) (Right "0b101101110")
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 (362) (496) (Right "0b110101101")
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 (350) (902) (Right "0b1001110010")
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 (197) (233) (Right "0b11010111")
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 (7) (5) (Left ((-1)))
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 (5) (1) (Left ((-1)))
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 (5) (5) (Right "0b101")
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 (1) (1) (Right "0b1")
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 (3) (9) (Right "0b110")
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 (25) (35) (Right "0b11110")
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 (10) (30) (Right "0b10100")
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 (100) (200) (Right "0b10010110")
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 (15) (15) (Right "0b1111")
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 (10) (10) (Right "0b1010")
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 (50) (100) (Right "0b1001011")
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 (15) (100) (Right "0b111010")
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 (200) (30) (Left ((-1)))
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 (51) (100) (Right "0b1001100")
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 (51) (50) (Left ((-1)))
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 (30) (200) (Right "0b1110011")
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 (3) (101) (Right "0b110100")
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 (35) (35) (Right "0b100011")
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 (4) (3) (Left ((-1)))
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 (50) (50) (Right "0b110010")
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 (4) (9) (Right "0b110")
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 (9) (50) (Right "0b11110")
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 (6) (5) (Left ((-1)))
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 (3) (6) (Right "0b100")
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 (9) (9) (Right "0b1001")
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 (6) (6) (Right "0b110")
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 (30) (201) (Right "0b1110100")
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 (25) (25) (Right "0b11001")
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 (15) (16) (Right "0b10000")
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 (9) (6) (Left ((-1)))
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 (200) (6) (Left ((-1)))
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 (3) (16) (Right "0b1010")
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 (9) (3) (Left ((-1)))
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 (1) (200) (Right "0b1100100")
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 (201) (200) (Left ((-1)))
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 (16) (30) (Right "0b10111")
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 (6) (7) (Right "0b110")
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 (201) (25) (Left ((-1)))
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 (14) (15) (Right "0b1110")
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 (2) (9) (Right "0b110")
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 (10) (6) (Left ((-1)))
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 (10) (4) (Left ((-1)))
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 (7) (30) (Right "0b10010")
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 (16) (5) (Left ((-1)))
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 (9) (10) (Right "0b1010")
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 (2) (2) (Right "0b10")
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 (101) (16) (Left ((-1)))
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 (6) (4) (Left ((-1)))
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 (16) (16) (Right "0b10000")
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 (49) (49) (Right "0b110001")
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 (101) (200) (Right "0b10010110")
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 (29) (30) (Right "0b11110")
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 (7) (3) (Left ((-1)))
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 (15) (14) (Left ((-1)))
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 (201) (31) (Left ((-1)))
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 (4) (2) (Left ((-1)))
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 (201) (201) (Right "0b11001001")
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 (2) (7) (Right "0b100")
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 (2) (10) (Right "0b110")
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 (4) (1) (Left ((-1)))
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 (15) (25) (Right "0b10100")
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 (30) (16) (Left ((-1)))
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 (8) (31) (Right "0b10100")
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 (5) (3) (Left ((-1)))
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 (4) (4) (Right "0b100")
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 (31) (30) (Left ((-1)))
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 (3) (1) (Left ((-1)))
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 (14) (32) (Right "0b10111")
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 (7) (10) (Right "0b1000")
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 (10) (5) (Left ((-1)))
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 (202) (25) (Left ((-1)))
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 (202) (15) (Left ((-1)))
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 (999999) (1000000) (Right "0b11110100001001000000")
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 (10000) (12000) (Right "0b10101011111000")
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 (54321) (98765) (Right "0b10010101011111111")
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 (123456) (789012) (Right "0b1101111011000101010")
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 (1) (100000) (Right "0b1100001101010000")
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 (100) (1000) (Right "0b1000100110")
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 (3000) (5000) (Right "0b111110100000")
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 (99998) (100003) (Right "0b11000011010100000")
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 (10000) (20000) (Right "0b11101010011000")
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 (3000) (20000) (Right "0b10110011101100")
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 (100) (12001) (Right "0b1011110100010")
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 (3000) (1000000) (Right "0b1111010011011111100")
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 (3000) (3000) (Right "0b101110111000")
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 (1000) (100) (Left ((-1)))
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 (100000) (1) (Left ((-1)))
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 (100003) (100003) (Right "0b11000011010100011")
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 (3000) (1000001) (Right "0b1111010011011111100")
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 (5000) (100003) (Right "0b1100110100010110")
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 (100003) (1) (Left ((-1)))
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 (3000) (999999) (Right "0b1111010011011111100")
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 (101) (1) (Left ((-1)))
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 (123456) (20001) (Left ((-1)))
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 (1000000) (100) (Left ((-1)))
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 (1000) (10) (Left ((-1)))
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 (1000001) (20000) (Left ((-1)))
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 (20001) (100003) (Right "0b1110101001100010")
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 (54322) (54321) (Left ((-1)))
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 (3000) (3001) (Right "0b101110111000")
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 (2999) (3001) (Right "0b101110111000")
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 (20000) (20000) (Right "0b100111000100000")
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 (19999) (20000) (Right "0b100111000100000")
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 (1000) (1000) (Right "0b1111101000")
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 (1000000) (1000000) (Right "0b11110100001001000000")
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 (999999) (3000) (Left ((-1)))
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 (3001) (3001) (Right "0b101110111001")
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 (999999) (999999) (Right "0b11110100001000111111")
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 (3001) (1000000) (Right "0b1111010011011111100")
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 (1) (12000) (Right "0b1011101110000")
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 (789012) (100002) (Left ((-1)))
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 (75) (100003) (Right "0b1100001101110111")
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 (75) (12000) (Right "0b1011110010110")
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 (1) (3001) (Right "0b10111011101")
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 (99) (100000) (Right "0b1100001110000010")
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 (999999) (1000) (Left ((-1)))
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 (10000) (98765) (Right "0b1101010001101110")
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 (100) (100) (Right "0b1100100")
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 (999999) (1000001) (Right "0b11110100001001000000")
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 (100003) (20000) (Left ((-1)))
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 (100) (99) (Left ((-1)))
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 (1000) (1000001) (Right "0b1111010001100010100")
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 (100002) (3000) (Left ((-1)))
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 (99) (1) (Left ((-1)))
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 (54321) (100) (Left ((-1)))
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 (100000) (2) (Left ((-1)))
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 (99) (20000) (Right "0b10011101000010")
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 (54321) (101) (Left ((-1)))
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 (99998) (100000) (Right "0b11000011010011111")
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 (100001) (1) (Left ((-1)))
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 (100002) (100003) (Right "0b11000011010100010")
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 (100001) (20000) (Left ((-1)))
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 (19999) (100001) (Right "0b1110101001100000")
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 (75) (75) (Right "0b1001011")
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 (1000000) (999999) (Left ((-1)))
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 (5000) (5000) (Right "0b1001110001000")
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 (2) (54322) (Right "0b110101000011010")
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 (99) (99) (Right "0b1100011")
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 (1000000) (54322) (Left ((-1)))
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 (19998) (100001) (Right "0b1110101001100000")
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 (54321) (54321) (Right "0b1101010000110001")
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 (10) (1) (Left ((-1)))
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 (20001) (99997) (Right "0b1110101001011111")
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 (101) (99997) (Right "0b1100001110000001")
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 (99997) (100) (Left ((-1)))
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 (999998) (999999) (Right "0b11110100001000111110")
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 (54321) (54322) (Right "0b1101010000110010")
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 (54321) (12000) (Left ((-1)))
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 (999998) (12000) (Left ((-1)))
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 (10) (9) (Left ((-1)))
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 (100001) (789012) (Right "0b1101100100001011010")
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 (123456) (98765) (Left ((-1)))
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 (20000) (99) (Left ((-1)))
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 (999997) (123456) (Left ((-1)))
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 (75) (99997) (Right "0b1100001101110100")
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 (100005) (789012) (Right "0b1101100100001011100")
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 (99999) (99) (Left ((-1)))
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 (101) (100000) (Right "0b1100001110000010")
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 (101) (1000) (Right "0b1000100110")
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 (54322) (789012) (Right "0b1100110111100100011")
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 (101) (100001) (Right "0b1100001110000011")
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 (10) (11) (Right "0b1010")
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 (999999) (12000) (Left ((-1)))
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 (3001) (99999) (Right "0b1100100100101100")
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 (5000) (3000) (Left ((-1)))
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 (99997) (99997) (Right "0b11000011010011101")
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 (789012) (789012) (Right "0b11000000101000010100")
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 (1000000) (54321) (Left ((-1)))
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 (54321) (99) (Left ((-1)))
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 (1000000) (1000001) (Right "0b11110100001001000000")
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 (3000) (75) (Left ((-1)))
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 (99999) (99998) (Left ((-1)))
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 (19997) (19998) (Right "0b100111000011110")
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 (2999) (2999) (Right "0b101110110111")
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 (100) (98) (Left ((-1)))
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 (99998) (100) (Left ((-1)))
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 (98765) (98765) (Right "0b11000000111001101")
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 (123456) (99) (Left ((-1)))
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 (100) (99997) (Right "0b1100001110000000")
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 (1000000) (75) (Left ((-1)))
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 (10000) (2999) (Left ((-1)))
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 (11999) (12000) (Right "0b10111011100000")
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 (100001) (100000) (Left ((-1)))
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 (5000) (100004) (Right "0b1100110100010110")
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 (3000) (12001) (Right "0b1110101001100")
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 (999998) (999998) (Right "0b11110100001000111110")
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 (54320) (54321) (Right "0b1101010000110000")
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 (12000) (1000000) (Right "0b1111011100010010000")
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 (3001) (123456) (Right "0b1111011011111100")
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 (99999) (20000) (Left ((-1)))
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 (100001) (789013) (Right "0b1101100100001011011")
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 (20000) (19998) (Left ((-1)))
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 (20001) (12001) (Left ((-1)))
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 (54323) (54321) (Left ((-1)))
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 (98) (12000) (Right "0b1011110100001")
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 (12000) (12000) (Right "0b10111011100000")
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 (999999) (100) (Left ((-1)))
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 (54320) (12000) (Left ((-1)))
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 (10000) (75) (Left ((-1)))
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 (3000) (99997) (Right "0b1100100100101010")
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 (100) (19997) (Right "0b10011101000000")
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 (1000000) (2999) (Left ((-1)))
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 (2) (100000) (Right "0b1100001101010001")
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 (999997) (3001) (Left ((-1)))
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 (3001) (3000) (Left ((-1)))
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 (100005) (100003) (Left ((-1)))
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 (100001) (100001) (Right "0b11000011010100001")
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 (100000) (100000) (Right "0b11000011010100000")
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 (20001) (20001) (Right "0b100111000100001")
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 (19999) (1) (Left ((-1)))
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 (2) (123456) (Right "0b1111000100100001")
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 (2) (1000) (Right "0b111110101")
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 (10) (999998) (Right "0b1111010000100100100")
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 (99998) (99) (Left ((-1)))
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 (3001) (2999) (Left ((-1)))
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 (12001) (12000) (Left ((-1)))
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 (98) (99) (Right "0b1100010")
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 (3000) (2999) (Left ((-1)))
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 (100) (999998) (Right "0b1111010000101010001")
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 (101) (101) (Right "0b1100101")
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 (99999) (100) (Left ((-1)))
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 (100) (54320) (Right "0b110101001001010")
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 (12000) (11998) (Left ((-1)))
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 (54321) (999998) (Right "0b10000000101100111000")
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 (9999) (9999) (Right "0b10011100001111")
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 (99997) (999999) (Right "0b10000110010001101110")
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 (98) (100002) (Right "0b1100001110000010")
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 (54321) (1000000) (Right "0b10000000101100111000")
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 (75) (11999) (Right "0b1011110010101")
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 (98) (98) (Right "0b1100010")
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 (10001) (10001) (Right "0b10011100010001")
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 (12001) (12001) (Right "0b10111011100001")
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 (789013) (789013) (Right "0b11000000101000010101")
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 (19998) (1000001) (Right "0b1111100100000110000")
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 (54320) (3001) (Left ((-1)))
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 (100) (99998) (Right "0b1100001110000001")
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 (73) (92) (Right "0b1010010")
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 (100001) (100004) (Right "0b11000011010100010")
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 (54320) (54320) (Right "0b1101010000110000")
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 (100004) (100003) (Left ((-1)))
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 (1) (5000) (Right "0b100111000100")
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 (100000) (100001) (Right "0b11000011010100000")
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 (54322) (99) (Left ((-1)))
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 (20001) (54322) (Right "0b1001000100101010")
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 (100004) (99997) (Left ((-1)))
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 (3000) (3002) (Right "0b101110111001")
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 (789013) (100004) (Left ((-1)))
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 (789013) (1000000) (Right "0b11011010011000101010")
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 (1000000) (1) (Left ((-1)))
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 (98765) (4999) (Left ((-1)))
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 (3001) (1) (Left ((-1)))
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 (99) (20001) (Right "0b10011101000010")
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 (2999) (3000) (Right "0b101110111000")
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 (54321) (54323) (Right "0b1101010000110010")
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 (99997) (54323) (Left ((-1)))
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 (54320) (3002) (Left ((-1)))
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 (99999) (20001) (Left ((-1)))
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 (20001) (11998) (Left ((-1)))
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 (999999) (92) (Left ((-1)))
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 (19998) (20000) (Right "0b100111000011111")
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 (100002) (19998) (Left ((-1)))
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 (1000) (3000) (Right "0b11111010000")
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 (10001) (100001) (Right "0b1101011011011001")
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 (3000) (789012) (Right "0b1100000101011100110")
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 (1000000) (999998) (Left ((-1)))
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 (2) (1) (Left ((-1)))
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 (100001) (10) (Left ((-1)))
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 (3002) (3001) (Left ((-1)))
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 (99998) (99998) (Right "0b11000011010011110")
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 (10) (1000000) (Right "0b1111010000100100101")
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 (100002) (10) (Left ((-1)))
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 (3001) (100003) (Right "0b1100100100101110")
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 (3001) (20000) (Right "0b10110011101100")
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 (20000) (10000) (Left ((-1)))
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 (1) (2) (Right "0b10")
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 (1) (19998) (Right "0b10011100010000")
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 (1) (20001) (Right "0b10011100010001")
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 (1000000) (789013) (Left ((-1)))
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 (1000001) (1000001) (Right "0b11110100001001000001")
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 (100) (101) (Right "0b1100100")
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 (2) (99) (Right "0b110010")
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 (20000) (100002) (Right "0b1110101001100001")
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 (9999) (3000) (Left ((-1)))
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 (2) (92) (Right "0b101111")
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 (100002) (100002) (Right "0b11000011010100010")
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 (4999) (20001) (Right "0b11000011010100")
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 (54322) (54322) (Right "0b1101010000110010")
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 (12000) (19998) (Right "0b11111001111111")
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 (1) (10) (Right "0b110")
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 (9) (75) (Right "0b101010")
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 (789011) (789011) (Right "0b11000000101000010011")
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 (2999) (54321) (Right "0b110111111110100")
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 (54322) (100) (Left ((-1)))
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 (3001) (999999) (Right "0b1111010011011111100")
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 (12000) (999999) (Right "0b1111011100010010000")
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 (123456) (1000000) (Right "0b10001001001001000000")
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 (3002) (75) (Left ((-1)))
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 (3000) (2998) (Left ((-1)))
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 (1000001) (73) (Left ((-1)))
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 (100001) (5000) (Left ((-1)))
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 (5000) (92) (Left ((-1)))
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 (100003) (5000) (Left ((-1)))
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 (100004) (100004) (Right "0b11000011010100100")
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 (20001) (123456) (Right "0b10001100000110000")
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 (99999) (100000) (Right "0b11000011010100000")
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 (1) (100) (Right "0b110010")
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 (20001) (20000) (Left ((-1)))
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 (20000) (3001) (Left ((-1)))
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 (1000000) (100004) (Left ((-1)))
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 (12001) (11998) (Left ((-1)))
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 (20001) (98765) (Right "0b1110011111110111")
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 (99) (100) (Right "0b1100100")
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 (19997) (100000) (Right "0b1110101001011110")
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 (2999) (54322) (Right "0b110111111110100")
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 (99997) (10001) (Left ((-1)))
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 (75) (20000) (Right "0b10011100110110")
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 (3000) (99999) (Right "0b1100100100101100")
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 (101) (100) (Left ((-1)))
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 (100) (19998) (Right "0b10011101000001")
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 (20002) (99997) (Right "0b1110101001100000")
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 (2998) (3001) (Right "0b101110111000")
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 (5001) (99998) (Right "0b1100110100010100")
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 (99998) (19999) (Left ((-1)))
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 (10) (99997) (Right "0b1100001101010100")
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 (98766) (98765) (Left ((-1)))
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 (100001) (100003) (Right "0b11000011010100010")
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 (3000) (12000) (Right "0b1110101001100")
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 (20000) (12000) (Left ((-1)))
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 (100001) (999999) (Right "0b10000110010001110000")
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 (2) (54323) (Right "0b110101000011010")
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 (1000000) (10) (Left ((-1)))
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 (5001) (102) (Left ((-1)))
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 (1000000) (3000) (Left ((-1)))
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 (54320) (5000) (Left ((-1)))
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 (19998) (99) (Left ((-1)))
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 (2998) (2998) (Right "0b101110110110")
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 (98765) (75) (Left ((-1)))
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 (999997) (100004) (Left ((-1)))
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 (789011) (99997) (Left ((-1)))
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 (100000) (20001) (Left ((-1)))
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 (789014) (11998) (Left ((-1)))
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 (789014) (789014) (Right "0b11000000101000010110")
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 (4999) (3000) (Left ((-1)))
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 (101) (54322) (Right "0b110101001001100")
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 (98) (100003) (Right "0b1100001110000010")
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 (11999) (11998) (Left ((-1)))
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 (102) (5001) (Right "0b100111111000")
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 (4998) (4999) (Right "0b1001110000110")
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 (100001) (1000) (Left ((-1)))
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 (10) (100) (Right "0b110111")
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 (12000) (999997) (Right "0b1111011100010001110")
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 (100002) (3002) (Left ((-1)))
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 (100002) (99999) (Left ((-1)))
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 (75) (9999) (Right "0b1001110101101")
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 (3000) (98) (Left ((-1)))
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 (11999) (11999) (Right "0b10111011011111")
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 (3000) (98765) (Right "0b1100011011000010")
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 (1000001) (2998) (Left ((-1)))
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 (999997) (999998) (Right "0b11110100001000111110")
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 (12001) (999999) (Right "0b1111011100010010000")
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 (19997) (19996) (Left ((-1)))
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 (2) (999) (Right "0b111110100")
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 (19997) (19997) (Right "0b100111000011101")
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 (98) (11998) (Right "0b1011110100000")
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 (99998) (98765) (Left ((-1)))
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 (1000000) (101) (Left ((-1)))
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 (100005) (20001) (Left ((-1)))
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 (74) (101) (Right "0b1011000")
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 (4998) (1) (Left ((-1)))
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 (99) (19999) (Right "0b10011101000001")
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 (123456) (75) (Left ((-1)))
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 (10) (789013) (Right "0b1100000010100010000")
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 (3001) (3002) (Right "0b101110111010")
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 (102) (102) (Right "0b1100110")
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 (100000) (1000001) (Right "0b10000110010001110000")
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 (100000) (20002) (Left ((-1)))
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 (1) (3000) (Right "0b10111011100")
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 (98765) (19999) (Left ((-1)))
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 (19996) (20000) (Right "0b100111000011110")
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 (19997) (100004) (Right "0b1110101001100000")
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 (54322) (12000) (Left ((-1)))
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 (11999) (1000000) (Right "0b1111011100010010000")
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 (18) (98765) (Right "0b1100000011110000")
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 (5000) (100) (Left ((-1)))
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 (101) (99999) (Right "0b1100001110000010")
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 (5001) (100) (Left ((-1)))
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 (19999) (1000000) (Right "0b1111100100000110000")
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 (999) (4999) (Right "0b101110110111")
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 (98765) (9999) (Left ((-1)))
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 (5000) (19997) (Right "0b11000011010010")
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 (2999) (99) (Left ((-1)))
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 (54321) (20002) (Left ((-1)))
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 (1000001) (92) (Left ((-1)))
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 (100001) (54321) (Left ((-1)))
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 (1) (1000000) (Right "0b1111010000100100000")
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 (99997) (100000) (Right "0b11000011010011110")
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 (100002) (99998) (Left ((-1)))
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 (100001) (54320) (Left ((-1)))
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 (54323) (3001) (Left ((-1)))
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 (19999) (999997) (Right "0b1111100100000101110")
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 (92) (1000000) (Right "0b1111010000101001110")
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 (12001) (75) (Left ((-1)))
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 (789013) (3000) (Left ((-1)))
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 (102) (1000) (Right "0b1000100111")
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 (123455) (99) (Left ((-1)))
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 (2999) (2998) (Left ((-1)))
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 (100001) (3001) (Left ((-1)))
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 (999) (10) (Left ((-1)))
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 (101) (11998) (Right "0b1011110100010")
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 (100002) (74) (Left ((-1)))
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 (2998) (100002) (Right "0b1100100100101100")
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 (999997) (999997) (Right "0b11110100001000111101")
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 (54322) (3000) (Left ((-1)))
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 (98) (10001) (Right "0b1001110111010")
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 (789013) (789012) (Left ((-1)))
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 (102) (19998) (Right "0b10011101000010")
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 (98765) (99997) (Right "0b11000010000110101")
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 (5000) (100001) (Right "0b1100110100010100")
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 (4999) (5000) (Right "0b1001110001000")
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 (1) (1000001) (Right "0b1111010000100100001")
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 (789012) (12001) (Left ((-1)))
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 (5001) (19999) (Right "0b11000011010100")
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 (99997) (99998) (Right "0b11000011010011110")
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 (1000001) (1000000) (Left ((-1)))
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 (98) (10) (Left ((-1)))
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 (999998) (999997) (Left ((-1)))
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 (999) (7) (Left ((-1)))
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 (100005) (100) (Left ((-1)))
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 (19999) (19999) (Right "0b100111000011111")
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 (999) (999) (Right "0b1111100111")
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 (789013) (789014) (Right "0b11000000101000010110")
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 (123456) (123456) (Right "0b11110001001000000")
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 (10) (99998) (Right "0b1100001101010100")
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 (103) (100002) (Right "0b1100001110000100")
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 (1000000) (9999) (Left ((-1)))
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 (12002) (12001) (Left ((-1)))
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 (17) (98765) (Right "0b1100000011101111")
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 (73) (999999) (Right "0b1111010000101000100")
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 (19997) (75) (Left ((-1)))
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 (75) (999999) (Right "0b1111010000101000101")
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 (100001) (54323) (Left ((-1)))
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 (10) (20002) (Right "0b10011100010110")
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 (99997) (99999) (Right "0b11000011010011110")
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 (789012) (54323) (Left ((-1)))
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 (999998) (1000) (Left ((-1)))
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 (11998) (11998) (Right "0b10111011011110")
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 (100004) (75) (Left ((-1)))
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 (789012) (20001) (Left ((-1)))
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 (99999) (99999) (Right "0b11000011010011111")
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 (102) (101) (Left ((-1)))
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 (5002) (5001) (Left ((-1)))
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 (3001) (100002) (Right "0b1100100100101110")
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 (11) (10000) (Right "0b1001110001110")
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 (1002) (1001) (Left ((-1)))
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 (99996) (99998) (Right "0b11000011010011101")
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 (789013) (98766) (Left ((-1)))
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 (100006) (12001) (Left ((-1)))
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 (54319) (3001) (Left ((-1)))
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 (54320) (999999) (Right "0b10000000101100111000")
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 (102) (999) (Right "0b1000100110")
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 (100000) (999) (Left ((-1)))
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 (3000) (54322) (Right "0b110111111110101")
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 (998) (998) (Right "0b1111100110")
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 (100005) (100006) (Right "0b11000011010100110")
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 (98766) (98766) (Right "0b11000000111001110")
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 (74) (11998) (Right "0b1011110010100")
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 (999998) (12001) (Left ((-1)))
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 (11) (9) (Left ((-1)))
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 (54320) (99997) (Right "0b10010110101100110")
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 (999999) (999998) (Left ((-1)))
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 (123455) (100) (Left ((-1)))
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 (98765) (98766) (Right "0b11000000111001110")
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 (101) (10) (Left ((-1)))
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 (10) (98765) (Right "0b1100000011101100")
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 (102) (54320) (Right "0b110101001001011")
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 (123455) (3000) (Left ((-1)))
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 (54320) (999) (Left ((-1)))
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 (20002) (998) (Left ((-1)))
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 (5002) (12000) (Right "0b10000100110101")
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 (789012) (98766) (Left ((-1)))
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 (999) (3000) (Right "0b11111010000")
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 (100000) (99999) (Left ((-1)))
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 (1000000) (73) (Left ((-1)))
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 (10001) (998) (Left ((-1)))
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 (20001) (19998) (Left ((-1)))
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 (5001) (10000) (Right "0b1110101001100")
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 (1) (73) (Right "0b100101")
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 (1003) (1000) (Left ((-1)))
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 (100006) (100003) (Left ((-1)))
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 (7) (2999) (Right "0b10111011111")
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 (12001) (20001) (Right "0b11111010000001")
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 (3002) (123456) (Right "0b1111011011111101")
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 (19996) (19996) (Right "0b100111000011100")
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 (19997) (1000001) (Right "0b1111100100000101111")
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 (98) (10000) (Right "0b1001110111001")
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 (100003) (54320) (Left ((-1)))
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 (2) (100003) (Right "0b1100001101010010")
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 (103) (10) (Left ((-1)))
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 (789012) (98) (Left ((-1)))
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 (2998) (20001) (Right "0b10110011101100")
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 (99) (2999) (Right "0b11000001101")
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 (98765) (3001) (Left ((-1)))
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 (1001) (10) (Left ((-1)))
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 (998) (997) (Left ((-1)))
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 (93) (5001) (Right "0b100111110011")
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 (20001) (4999) (Left ((-1)))
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 (54322) (2998) (Left ((-1)))
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 (66) (66) (Right "0b1000010")
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 (99998) (99999) (Right "0b11000011010011110")
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 (1000) (20000) (Right "0b10100100000100")
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 (3000) (100000) (Right "0b1100100100101100")
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 (99998) (99997) (Left ((-1)))
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 (100000) (54321) (Left ((-1)))
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 (1000001) (100002) (Left ((-1)))
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 (54323) (54320) (Left ((-1)))
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 (100) (92) (Left ((-1)))
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 (9999) (5001) (Left ((-1)))
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 (5000) (998) (Left ((-1)))
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 (123455) (12001) (Left ((-1)))
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 (54323) (54323) (Right "0b1101010000110011")
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 (11) (100) (Right "0b111000")
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 (999) (1000) (Right "0b1111101000")
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 (999) (1001) (Right "0b1111101000")
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 (99998) (54320) (Left ((-1)))
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 (54320) (3000) (Left ((-1)))
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 (123455) (123456) (Right "0b11110001001000000")
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 (5000) (2) (Left ((-1)))
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 (1) (99998) (Right "0b1100001101010000")
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 (123456) (123455) (Left ((-1)))
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 (10000) (10000) (Right "0b10011100010000")
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 (100) (789012) (Right "0b1100000010100111100")
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 (98766) (1) (Left ((-1)))
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 (10002) (10000) (Left ((-1)))
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 (98765) (10000) (Left ((-1)))
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 (99998) (9999) (Left ((-1)))
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 (789012) (10000) (Left ((-1)))
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 (123455) (123457) (Right "0b11110001001000000")
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 (10000) (20001) (Right "0b11101010011000")
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 (100) (1) (Left ((-1)))
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 (789012) (789011) (Left ((-1)))
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 (10001) (20000) (Right "0b11101010011000")
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 (789011) (100000) (Left ((-1)))
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 (10003) (10003) (Right "0b10011100010011")
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 (1) (98765) (Right "0b1100000011100111")
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 (123455) (100003) (Left ((-1)))
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 (123455) (123455) (Right "0b11110001000111111")
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 (123456) (789011) (Right "0b1101111011000101010")
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 (789011) (1000000) (Right "0b11011010011000101010")
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 (123456) (1000) (Left ((-1)))
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 (20000) (9999) (Left ((-1)))
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 (99999) (54321) (Left ((-1)))
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 (98765) (98764) (Left ((-1)))
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 (99999) (789012) (Right "0b1101100100001011010")
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 (12000) (789012) (Right "0b1100001110001111010")
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 (98764) (98765) (Right "0b11000000111001100")
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 (123454) (123455) (Right "0b11110001000111110")
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 (123456) (54321) (Left ((-1)))
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 (98765) (100003) (Right "0b11000010000111000")
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 (123457) (98766) (Left ((-1)))
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 (98764) (10000) (Left ((-1)))
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 (98762) (98763) (Right "0b11000000111001010")
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 (1000) (100003) (Right "0b1100010101000110")
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 (100) (98766) (Right "0b1100000100011001")
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 (10002) (789011) (Right "0b1100001100010010010")
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 (98763) (123455) (Right "0b11011001000000101")
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 (123458) (98767) (Left ((-1)))
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 (98764) (123456) (Right "0b11011001000000110")
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 (10002) (20000) (Right "0b11101010011001")
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 (123458) (1) (Left ((-1)))
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 (98763) (98763) (Right "0b11000000111001011")
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 (98764) (98764) (Right "0b11000000111001100")
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 (3000) (99) (Left ((-1)))
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 (10001) (2) (Left ((-1)))
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 (100000) (789011) (Right "0b1101100100001011010")
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 (11999) (789011) (Right "0b1100001110001111001")
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 (1000) (123456) (Right "0b1111001100010100")
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 (99999) (98765) (Left ((-1)))
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 (123457) (123457) (Right "0b11110001001000001")
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 (789011) (999999) (Right "0b11011010011000101001")
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 (98766) (5000) (Left ((-1)))
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 (98764) (9999) (Left ((-1)))
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 (99999) (789011) (Right "0b1101100100001011001")
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 (1000) (98767) (Right "0b1100001011011100")
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 (98764) (20000) (Left ((-1)))
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 (4999) (1) (Left ((-1)))
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 (2) (123455) (Right "0b1111000100100000")
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 (123456) (99998) (Left ((-1)))
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 (20000) (54320) (Right "0b1001000100101000")
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 (10001) (9999) (Left ((-1)))
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 (789011) (12000) (Left ((-1)))
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 (100) (20002) (Right "0b10011101000011")
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 (12001) (789012) (Right "0b1100001110001111010")
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 (1001) (1001) (Right "0b1111101001")
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 (20001) (19999) (Left ((-1)))
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 (20001) (100000) (Right "0b1110101001100000")
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 (21) (6) (Left ((-1)))
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 (98767) (98767) (Right "0b11000000111001111")
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 (99999) (789013) (Right "0b1101100100001011010")
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 (10002) (10002) (Right "0b10011100010010")
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 (12001) (100003) (Right "0b1101101011000010")
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 (5001) (5001) (Right "0b1001110001001")
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 (10001) (10000) (Left ((-1)))
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 (20002) (100000) (Right "0b1110101001100001")
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 (99999) (1000) (Left ((-1)))
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 (98765) (10002) (Left ((-1)))
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 (123456) (999999) (Right "0b10001001001001000000")
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 (4999) (20002) (Right "0b11000011010100")
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 (1001) (100) (Left ((-1)))
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 (1001) (1002) (Right "0b1111101010")
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 (12000) (789011) (Right "0b1100001110001111010")
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 (5001) (5000) (Left ((-1)))
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 (101) (54321) (Right "0b110101001001011")
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 (98764) (10002) (Left ((-1)))
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 (98765) (1000) (Left ((-1)))
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 (10002) (54321) (Right "0b111110110100010")
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 (10000) (54321) (Right "0b111110110100000")
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 (123456) (20000) (Left ((-1)))
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 (20001) (98764) (Right "0b1110011111110110")
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 (789013) (54320) (Left ((-1)))
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 (19999) (5001) (Left ((-1)))
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 (12000) (68) (Left ((-1)))
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 (98766) (5) (Left ((-1)))
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 (1002) (1003) (Right "0b1111101010")
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 (99999) (123457) (Right "0b11011010001110000")
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 (10003) (123456) (Right "0b10000010010101010")
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 (10002) (98766) (Right "0b1101010001110000")
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 (98764) (1001) (Left ((-1)))
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 (5001) (99) (Left ((-1)))
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 (98763) (98762) (Left ((-1)))
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 (9999) (10000) (Right "0b10011100010000")
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 (1000) (10002) (Right "0b1010101111101")
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 (123454) (98765) (Left ((-1)))
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 (10000) (100003) (Right "0b1101011011011010")
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 (98764) (100) (Left ((-1)))
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 (12000) (1001) (Left ((-1)))
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 (1002) (98763) (Right "0b1100001011011010")
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 (10001) (10002) (Right "0b10011100010010")
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 (12001) (68) (Left ((-1)))
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 (789013) (54319) (Left ((-1)))
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 (123458) (99) (Left ((-1)))
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 (4998) (19999) (Right "0b11000011010010")
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 (5) (54321) (Right "0b110101000011011")
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 (98765) (789012) (Right "0b1101100010111110000")
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 (98763) (99998) (Right "0b11000010000110100")
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 (98764) (99998) (Right "0b11000010000110101")
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 (99998) (1002) (Left ((-1)))
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 (1001) (123456) (Right "0b1111001100010100")
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 (999999) (54321) (Left ((-1)))
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 (789013) (789011) (Left ((-1)))
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 (6) (2) (Left ((-1)))
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 (123455) (54321) (Left ((-1)))
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 (54320) (1000) (Left ((-1)))
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 (10003) (54321) (Right "0b111110110100010")
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 (20000) (3000) (Left ((-1)))
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 (98762) (3000) (Left ((-1)))
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 (54319) (3000) (Left ((-1)))
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 (10000) (123455) (Right "0b10000010010101000")
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 (1002) (1002) (Right "0b1111101010")
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 (999) (9999) (Right "0b1010101111011")
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 (98767) (98763) (Left ((-1)))
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 (5) (98763) (Right "0b1100000011101000")
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 (99) (98) (Left ((-1)))
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 (5002) (98764) (Right "0b1100101010101011")
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 (10000) (10002) (Right "0b10011100010001")
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 (98764) (10001) (Left ((-1)))
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 (20002) (20002) (Right "0b100111000100010")
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 (10003) (5001) (Left ((-1)))
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 (123454) (98764) (Left ((-1)))
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 (10003) (10002) (Left ((-1)))
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 (98766) (99) (Left ((-1)))
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 (10002) (1000) (Left ((-1)))
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 (10000) (54320) (Right "0b111110110100000")
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 (1002) (1) (Left ((-1)))
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 (98762) (98762) (Right "0b11000000111001010")
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 (10002) (5000) (Left ((-1)))
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 (123454) (123454) (Right "0b11110001000111110")
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 (98766) (54320) (Left ((-1)))
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 (5000) (99) (Left ((-1)))
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 (54320) (98765) (Right "0b10010101011111110")
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 (10003) (5002) (Left ((-1)))
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 (98766) (10000) (Left ((-1)))
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 (19999) (100003) (Right "0b1110101001100001")
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 (789010) (789010) (Right "0b11000000101000010010")
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 (98765) (5000) (Left ((-1)))
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 (20002) (10002) (Left ((-1)))
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 (1) (1002) (Right "0b111110110")
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 (101) (20002) (Right "0b10011101000100")
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 (1) (98763) (Right "0b1100000011100110")
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 (100) (19999) (Right "0b10011101000010")
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 (789013) (54318) (Left ((-1)))
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 (98763) (99) (Left ((-1)))
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 (98762) (10001) (Left ((-1)))
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 (5002) (99) (Left ((-1)))
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 (54321) (5000) (Left ((-1)))
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 (68) (98762) (Right "0b1100000100000111")
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 (100) (789010) (Right "0b1100000010100111011")
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 (98762) (123455) (Right "0b11011001000000100")
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 (100) (98765) (Right "0b1100000100011000")
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 (1003) (1003) (Right "0b1111101011")
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 (54318) (54318) (Right "0b1101010000101110")
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 (5001) (100000) (Right "0b1100110100010100")
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 (123458) (123458) (Right "0b11110001001000010")
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 (789014) (100000) (Left ((-1)))
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 (5003) (5002) (Left ((-1)))
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 (789012) (9999) (Left ((-1)))
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 (68) (98769) (Right "0b1100000100001010")
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 (68) (67) (Left ((-1)))
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 (9999) (789012) (Right "0b1100001100010010010")
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 (5001) (12000) (Right "0b10000100110100")
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 (10001) (54321) (Right "0b111110110100001")
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 (20001) (3000) (Left ((-1)))
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 (123457) (123456) (Left ((-1)))
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 (999) (99999) (Right "0b1100010101000011")
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 (10000) (11999) (Right "0b10101011111000")
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 (67) (67) (Right "0b1000011")
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 (1) (6) (Right "0b100")
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 (98762) (9999) (Left ((-1)))
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 (1) (5001) (Right "0b100111000101")
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 (12000) (54320) (Right "0b1000000110001000")
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 (10001) (789011) (Right "0b1100001100010010010")
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 (2) (5) (Right "0b100")
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 (54322) (98764) (Right "0b10010101011111111")
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 (5001) (99999) (Right "0b1100110100010100")
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 (5001) (123456) (Right "0b1111101011100100")
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 (1000000) (67) (Left ((-1)))
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 (5002) (100000) (Right "0b1100110100010101")
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 (1002) (11999) (Right "0b1100101100100")
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 (12000) (98767) (Right "0b1101100001011000")
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 (123455) (123454) (Left ((-1)))
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 (21) (99) (Right "0b111100")
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 (98761) (100003) (Right "0b11000010000110110")
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 (1000) (67) (Left ((-1)))
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 (99998) (101) (Left ((-1)))
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 (54322) (2) (Left ((-1)))
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 (1000) (999) (Left ((-1)))
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 (2) (5003) (Right "0b100111000110")
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 (20001) (10002) (Left ((-1)))
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 (123457) (5) (Left ((-1)))
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 (5) (1003) (Right "0b111111000")
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 (21) (7) (Left ((-1)))
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 (100003) (54321) (Left ((-1)))
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 (9999) (98762) (Right "0b1101010001101100")
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 (789012) (1) (Left ((-1)))
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 (54321) (1000001) (Right "0b10000000101100111001")
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 (98769) (98769) (Right "0b11000000111010001")
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 (98) (1) (Left ((-1)))
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 (99999) (5) (Left ((-1)))
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 (1000001) (1000002) (Right "0b11110100001001000010")
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 (5003) (100000) (Right "0b1100110100010110")
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 (54318) (10002) (Left ((-1)))
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 (100) (789009) (Right "0b1100000010100111010")
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 (123455) (5000) (Left ((-1)))
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 (10001) (10004) (Right "0b10011100010010")
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 (20001) (98769) (Right "0b1110011111111001")
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 (123456) (101) (Left ((-1)))
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 (10004) (99998) (Right "0b1101011011011001")
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 (9999) (98763) (Right "0b1101010001101101")
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 (20002) (1) (Left ((-1)))
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 (9999) (54320) (Right "0b111110110100000")
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 (9999) (10003) (Right "0b10011100010001")
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 (12002) (68) (Left ((-1)))
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 (123454) (100003) (Left ((-1)))
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 (10003) (100001) (Right "0b1101011011011010")
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 (100) (1001) (Right "0b1000100110")
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 (54318) (54321) (Right "0b1101010000110000")
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 (100) (20000) (Right "0b10011101000010")
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 (20002) (20001) (Left ((-1)))
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 (123454) (11999) (Left ((-1)))
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 (123456) (3000) (Left ((-1)))
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 (100003) (3000) (Left ((-1)))
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 (1003) (1004) (Right "0b1111101100")
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 (100004) (99998) (Left ((-1)))
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 (1000) (1002) (Right "0b1111101001")
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 (1) (20002) (Right "0b10011100010010")
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 (1000) (99996) (Right "0b1100010101000010")
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 (100003) (100002) (Left ((-1)))
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 (68) (101) (Right "0b1010100")
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 (1002) (2) (Left ((-1)))
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 (9998) (10003) (Right "0b10011100010000")
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 (789009) (98767) (Left ((-1)))
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 (9998) (6) (Left ((-1)))
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 (68) (789009) (Right "0b1100000010100101010")
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 (10001) (11999) (Right "0b10101011111000")
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 (12000) (12001) (Right "0b10111011100000")
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 (1000002) (1000002) (Right "0b11110100001001000010")
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 (1000001) (789013) (Left ((-1)))
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 (123458) (123456) (Left ((-1)))
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 (54321) (20001) (Left ((-1)))
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 (54322) (99998) (Right "0b10010110101101000")
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 (998) (20002) (Right "0b10100100000100")
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 (789011) (54319) (Left ((-1)))
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 (2) (4) (Right "0b11")
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 (22) (20002) (Right "0b10011100011100")
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 (98762) (123457) (Right "0b11011001000000110")
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 (123454) (12000) (Left ((-1)))
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 (98769) (10001) (Left ((-1)))
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 (999999) (4999) (Left ((-1)))
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 (54321) (20000) (Left ((-1)))
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 (123456) (123457) (Right "0b11110001001000000")
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 (100004) (20001) (Left ((-1)))
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 (99996) (99999) (Right "0b11000011010011110")
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 (20000) (10001) (Left ((-1)))
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 (100001) (10004) (Left ((-1)))
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 (789013) (20000) (Left ((-1)))
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 (54323) (98764) (Right "0b10010101100000000")
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 (123455) (123458) (Right "0b11110001001000000")
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 (123457) (54321) (Left ((-1)))
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 (10001) (123456) (Right "0b10000010010101000")
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 (98765) (12000) (Left ((-1)))
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 (54323) (5) (Left ((-1)))
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 (123458) (123455) (Left ((-1)))
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 (100002) (9999) (Left ((-1)))
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 (99996) (100001) (Right "0b11000011010011110")
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 (98) (999999) (Right "0b1111010000101010000")
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 (789011) (101) (Left ((-1)))
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 (100000) (100004) (Right "0b11000011010100010")
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 (10001) (98) (Left ((-1)))
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 (54319) (54319) (Right "0b1101010000101111")
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 (54321) (99999) (Right "0b10010110101101000")
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 (100003) (10002) (Left ((-1)))
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 (10003) (67) (Left ((-1)))
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 (998) (11999) (Right "0b1100101100010")
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 (102) (9998) (Right "0b1001110111010")
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 (1) (54320) (Right "0b110101000011000")
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 (98766) (98761) (Left ((-1)))
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 (100005) (1004) (Left ((-1)))
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 (54321) (123455) (Right "0b10101101100111000")
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 (98763) (10001) (Left ((-1)))
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 (10004) (10004) (Right "0b10011100010100")
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 (98766) (10004) (Left ((-1)))
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 (123457) (101) (Left ((-1)))
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 (789013) (20001) (Left ((-1)))
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 (1003) (54320) (Right "0b110110000001110")
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 (1003) (3001) (Right "0b11111010010")
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 (4999) (789010) (Right "0b1100000111011001100")
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 (1) (100003) (Right "0b1100001101010010")
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 (98767) (98766) (Left ((-1)))
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 (9998) (999) (Left ((-1)))
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 (789010) (1000) (Left ((-1)))
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 (100003) (2999) (Left ((-1)))
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 (2) (54320) (Right "0b110101000011001")
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 (3000) (20001) (Right "0b10110011101100")
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 (10001) (99999) (Right "0b1101011011011000")
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 (10002) (66) (Left ((-1)))
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 (101) (20000) (Right "0b10011101000010")
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 (98765) (1003) (Left ((-1)))
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 (98766) (789013) (Right "0b1101100010111110010")
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 (4999) (4999) (Right "0b1001110000111")
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 (123457) (100001) (Left ((-1)))
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 (54319) (101) (Left ((-1)))
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 (54323) (98763) (Right "0b10010101011111111")
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 (21) (5) (Left ((-1)))
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 (123454) (54321) (Left ((-1)))
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 (54322) (99997) (Right "0b10010110101101000")
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 (789011) (1001) (Left ((-1)))
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 (99999) (20002) (Left ((-1)))
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 (5003) (5001) (Left ((-1)))
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 (789015) (123455) (Left ((-1)))
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 (10003) (2) (Left ((-1)))
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 (5002) (5002) (Right "0b1001110001010")
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 (789012) (11999) (Left ((-1)))
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 (99996) (22) (Left ((-1)))
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 (98763) (98764) (Right "0b11000000111001100")
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 (54319) (789009) (Right "0b1100110111100100000")
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 (1002) (1000) (Left ((-1)))
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 (7) (999) (Right "0b111110111")
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 (101) (123456) (Right "0b1111000101010010")
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 (11999) (1002) (Left ((-1)))
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 (12000) (9998) (Left ((-1)))
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 (100) (4) (Left ((-1)))
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 (20002) (98762) (Right "0b1110011111110110")
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 (1004) (98764) (Right "0b1100001011011100")
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 (1000002) (10003) (Left ((-1)))
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 (54317) (54316) (Left ((-1)))
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 (100004) (4998) (Left ((-1)))
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 (21) (98765) (Right "0b1100000011110001")
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 (9997) (10003) (Right "0b10011100010000")
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 (1000) (98761) (Right "0b1100001011011000")
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 (5000) (5001) (Right "0b1001110001000")
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 (67) (1000000) (Right "0b1111010000101000010")
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 (24) (98764) (Right "0b1100000011110010")
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 (99996) (1000000) (Right "0b10000110010001101110")
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 (54322) (123457) (Right "0b10101101100111010")
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 (999999) (789012) (Left ((-1)))
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 (3000) (100003) (Right "0b1100100100101110")
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 (9999) (9998) (Left ((-1)))
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 (98763) (5001) (Left ((-1)))
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 (54319) (100001) (Right "0b10010110101101000")
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 (789013) (5001) (Left ((-1)))
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 (1) (99996) (Right "0b1100001101001110")
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 (54320) (4998) (Left ((-1)))
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 (99999) (102) (Left ((-1)))
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 (5002) (1000) (Left ((-1)))
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 (7) (7) (Right "0b111")
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 (102) (12000) (Right "0b1011110100011")
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 (98) (1000000) (Right "0b1111010000101010001")
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 (99998) (10003) (Left ((-1)))
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 (99998) (54319) (Left ((-1)))
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 (100004) (1004) (Left ((-1)))
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 (100001) (12000) (Left ((-1)))
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 (1) (98766) (Right "0b1100000011101000")
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 (20002) (5) (Left ((-1)))
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 (123455) (100004) (Left ((-1)))
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 (98770) (10001) (Left ((-1)))
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 (99) (1000) (Right "0b1000100110")
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 (123457) (20002) (Left ((-1)))
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 (999) (20002) (Right "0b10100100000100")
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 (19999) (20001) (Right "0b100111000100000")
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 (99998) (123457) (Right "0b11011010001110000")
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 (98) (98764) (Right "0b1100000100010111")
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 (98765) (4998) (Left ((-1)))
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 (123457) (98770) (Left ((-1)))
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 (1000) (54318) (Right "0b110110000001011")
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 (22) (101) (Right "0b111110")
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 (123458) (10003) (Left ((-1)))
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 (54320) (1000000) (Right "0b10000000101100111000")
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 (100003) (100004) (Right "0b11000011010100100")
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 (10003) (54315) (Right "0b111110110011111")
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 (100) (54319) (Right "0b110101001001010")
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 (67) (999999) (Right "0b1111010000101000001")
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 (67) (999998) (Right "0b1111010000101000000")
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 (98765) (10004) (Left ((-1)))
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 (99999) (5001) (Left ((-1)))
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 (12002) (12002) (Right "0b10111011100010")
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 (99995) (1003) (Left ((-1)))
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 (54320) (20001) (Left ((-1)))
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 (10004) (5001) (Left ((-1)))
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 (98) (123457) (Right "0b1111000101010010")
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 (7) (6) (Left ((-1)))
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 (54317) (2) (Left ((-1)))
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 (123456) (9997) (Left ((-1)))
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 (9998) (789010) (Right "0b1100001100010010000")
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 (99999) (1000001) (Right "0b10000110010001110000")
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 (99998) (20001) (Left ((-1)))
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 (789009) (123458) (Left ((-1)))
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 (97) (97) (Right "0b1100001")
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 (1000002) (98766) (Left ((-1)))
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 (4997) (19999) (Right "0b11000011010010")
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 (11998) (12000) (Right "0b10111011011111")
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 (1000) (123457) (Right "0b1111001100010100")
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 (19999) (789012) (Right "0b1100010110000011010")
  putStrLn "ok 949 HEP_OK_TOKEN"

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
  putStrLn "OK"
