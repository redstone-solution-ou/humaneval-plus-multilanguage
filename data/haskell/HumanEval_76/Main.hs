module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> Integer -> Integer -> Bool -> IO ()
check c x n expected = do
  let result = isSimplePower x n
  unless (result == expected) $ do
    hPutStrLn stderr $
      "case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 (16) (2) True
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 (143214) (16) False
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 (4) (2) True
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 (9) (3) True
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 (16) (4) True
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 (24) (2) False
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 (128) (4) False
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 (12) (6) False
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 (1) (1) True
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 (1) (12) True
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 (25) (5) True
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 (81) (3) True
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 (64) (4) True
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 (36) (6) True
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 (10) (2) False
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 (20) (5) False
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 (15) (3) False
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 (35) (5) False
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 (49) (7) True
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 (125) (5) True
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 (5) (5) True
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 (23) (5) False
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 (25) (23) False
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 (23) (2) False
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 (21) (2) False
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 (6) (5) False
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 (6) (7) False
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 (81) (6) False
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 (64) (6) False
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 (2) (2) True
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 (2) (5) False
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 (23) (23) True
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 (25) (6) False
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 (82) (3) False
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 (82) (7) False
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 (81) (81) True
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 (10) (3) False
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 (36) (5) False
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 (15) (23) False
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 (7) (15) False
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 (82) (2) False
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 (10) (81) False
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 (49) (8) False
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 (81) (7) False
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 (21) (35) False
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 (20) (23) False
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 (81) (25) False
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 (35) (35) True
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 (81) (5) False
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 (83) (4) False
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 (64) (21) False
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 (23) (81) False
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 (64) (64) True
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 (49) (82) False
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 (8) (6) False
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 (4) (5) False
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 (125) (2) False
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 (82) (1) False
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 (8) (64) False
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 (11) (23) False
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 (49) (4) False
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 (11) (7) False
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 (125) (6) False
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 (24) (25) False
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 (64) (5) False
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 (5) (4) False
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 (20) (19) False
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 (15) (15) True
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 (82) (5) False
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 (4) (4) True
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 (11) (11) True
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 (25) (25) True
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 (24) (10) False
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 (3) (10) False
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 (23) (15) False
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 (82) (82) True
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 (11) (10) False
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 (80) (81) False
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 (3) (2) False
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 (36) (36) True
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 (8) (5) False
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 (5) (6) False
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 (35) (49) False
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 (6) (6) True
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 (19) (5) False
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 (8) (49) False
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 (49) (49) True
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 (37) (6) False
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 (3) (4) False
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 (65) (64) False
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 (6) (81) False
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 (37) (15) False
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 (65) (5) False
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 (10) (11) False
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 (82) (65) False
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 (82) (23) False
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 (24) (23) False
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 (66) (65) False
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 (10) (10) True
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 (7) (11) False
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 (7) (25) False
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 (4) (24) False
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 (49) (3) False
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 (84) (84) True
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 (2187) (3) True
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 (8192) (4) False
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 (16777216) (4) True
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 (1099511627776) (2) True
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 (4722366482869645213696) (6) False
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 (27) (3) True
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 (243) (3) True
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 (245) (5) False
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 (65536) (2) True
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 (245) (27) False
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 (2188) (3) False
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 (4722366482869645213696) (4722366482869645213696) True
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 (245) (245) True
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 (2188) (2189) False
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 (4) (3) False
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 (2189) (2189) True
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 (4) (65536) False
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 (243) (2) False
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 (65537) (65536) False
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 (2189) (2188) False
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 (2) (6) False
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 (2187) (2189) False
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 (245) (244) False
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 (81) (2188) False
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 (16777216) (16777217) False
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 (5) (27) False
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 (243) (6) False
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 (82) (245) False
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 (3) (3) True
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 (4) (16777217) False
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 (245) (16777217) False
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 (2188) (2188) True
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 (81) (16777217) False
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 (243) (4) False
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 (245) (2188) False
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 (242) (16777216) False
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 (3) (65537) False
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 (2188) (16777216) False
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 (246) (5) False
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 (242) (1099511627776) False
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 (240) (240) True
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 (1099511627776) (2187) False
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 (2188) (2) False
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 (3) (65536) False
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 (243) (16777217) False
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 (16777217) (81) False
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 (242) (242) True
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 (6) (4722366482869645213696) False
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 (16777217) (16777216) False
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 (243) (243) True
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 (26) (27) False
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 (4722366482869645213696) (1099511627776) False
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 (4722366482869645213695) (4722366482869645213696) False
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 (245) (16777216) False
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 (2) (81) False
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 (4722366482869645213695) (4) False
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 (4) (2187) False
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 (65536) (65536) True
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 (4) (16777216) False
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 (82) (246) False
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 (16777217) (16777217) True
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 (3) (5) False
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 (65537) (5) False
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 (27) (246) False
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 (2188) (16777217) False
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 (82) (4722366482869645213696) False
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 (4722366482869645213696) (1099511627777) False
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 (4722366482869645213695) (4722366482869645213695) True
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 (2187) (244) False
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 (65537) (245) False
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 (16777216) (16777216) True
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 (4722366482869645213695) (4722366482869645213697) False
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 (65536) (65537) False
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 (4722366482869645213696) (4722366482869645213695) False
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 (243) (242) False
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 (2187) (1099511627776) False
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 (2189) (3) False
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 (1099511627775) (1099511627775) True
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 (246) (246) True
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 (65537) (3) False
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 (240) (16777216) False
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 (1099511627776) (242) False
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 (16777215) (16777216) False
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 (4722366482869645213696) (65537) False
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 (246) (245) False
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 (81) (246) False
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 (8192) (27) False
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 (16777215) (245) False
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 (16777216) (240) False
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 (246) (65536) False
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 (2187) (245) False
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 (244) (1099511627776) False
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 (5) (1) False
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 (65537) (6) False
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 (65537) (65537) True
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 (4) (1099511627775) False
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 (2) (16777217) False
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 (2188) (2187) False
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 (1099511627776) (1) False
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 (2) (4722366482869645213695) False
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 (240) (2188) False
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 (27) (16777217) False
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 (82) (4722366482869645213697) False
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 (1099511627776) (1099511627777) False
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 (4722366482869645213695) (2188) False
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 (1099511627775) (1099511627776) False
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 (2187) (2188) False
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 (1099511627775) (244) False
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 (244) (244) True
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 (246) (243) False
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 (2187) (2187) True
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 (1099511627775) (5) False
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 (4) (246) False
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 (16777215) (4) False
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 (2186) (2187) False
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 (1099511627777) (2187) False
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 (16777216) (27) False
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 (2186) (2186) True
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 (65537) (1099511627776) False
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 (2187) (16777216) False
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 (246) (16777217) False
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 (65538) (65536) False
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 (1099511627777) (3) False
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 (80) (2188) False
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 (27) (245) False
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 (83) (82) False
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 (3) (4722366482869645213695) False
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 (247) (246) False
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 (1099511627777) (4722366482869645213696) False
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 (83) (81) False
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 (4722366482869645213697) (4722366482869645213695) False
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 (5) (245) False
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 (247) (247) True
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 (246) (247) False
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 (81) (4722366482869645213696) False
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 (1) (4) True
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 (243) (65536) False
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 (244) (27) False
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 (246) (2189) False
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 (2187) (16777215) False
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 (246) (16777215) False
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 (27) (27) True
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 (4) (4722366482869645213696) False
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 (245) (2189) False
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 (5) (3) False
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 (16777216) (2188) False
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 (1099511627778) (243) False
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 (2188) (1099511627777) False
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 (27) (2188) False
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 (2188) (6) False
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 (16777216) (28) False
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 (2187) (6) False
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 (4722366482869645213696) (27) False
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 (2) (82) False
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 (245) (246) False
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 (2) (1099511627778) False
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 (16777215) (27) False
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 (4722366482869645213695) (2) False
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 (1099511627778) (241) False
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 (244) (65537) False
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 (80) (243) False
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 (1099511627777) (16777216) False
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 (241) (240) False
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 (246) (2) False
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 (8192) (1099511627778) False
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 (4722366482869645213696) (244) False
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 (246) (244) False
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 (65536) (4722366482869645213697) False
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 (2186) (3) False
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 (82) (4722366482869645213695) False
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 (246) (4722366482869645213695) False
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 (16777216) (6) False
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 (27) (28) False
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 (66) (95) False
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 (26) (246) False
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 (2187) (2186) False
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 (4722366482869645213698) (4722366482869645213695) False
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 (246) (1099511627776) False
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 (4) (2188) False
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 (66) (66) True
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 (4) (82) False
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 (81) (243) False
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 (4722366482869645213697) (4722366482869645213697) True
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 (81) (16777216) False
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 (1) (27) True
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 (95) (4) False
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 (3) (242) False
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 (241) (82) False
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 (65538) (65537) False
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 (65536) (26) False
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 (81) (65538) False
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 (1) (245) True
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 (1099511627778) (1099511627777) False
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 (2) (3) False
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 (242) (82) False
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 (240) (65537) False
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 (1099511627778) (1099511627778) True
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 (2186) (1099511627775) False
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 (244) (6) False
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 (83) (1) False
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 (8192) (8192) True
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 (2187) (242) False
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 (65537) (27) False
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 (2186) (5) False
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 (247) (4722366482869645213697) False
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 (28) (2190) False
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 (0) (1) False
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 (1099511627775) (1) False
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 (4) (80) False
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 (245) (1099511627775) False
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 (1) (2) True
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 (65538) (65538) True
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 (4722366482869645213695) (81) False
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 (4722366482869645213693) (4722366482869645213693) True
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 (241) (65538) False
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 (2187) (1099511627774) False
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 (65537) (81) False
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 (4722366482869645213696) (2187) False
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 (1099511627776) (2190) False
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 (16777215) (2188) False
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 (242) (1) False
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 (1099511627777) (1099511627777) True
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 (4722366482869645213696) (3) False
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 (96) (4) False
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 (242) (2190) False
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 (2186) (82) False
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 (242) (241) False
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 (1099511627777) (1099511627776) False
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 (16777215) (26) False
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 (65536) (5) False
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 (1099511627776) (4722366482869645213693) False
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 (2190) (241) False
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 (3) (16777217) False
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 (1099511627775) (1099511627774) False
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 (1099511627778) (4722366482869645213695) False
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 (245) (247) False
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 (16777217) (2188) False
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 (245) (4) False
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 (66) (16777214) False
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 (65537) (2185) False
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 (1) (3) True
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 (2188) (1099511627776) False
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 (65538) (244) False
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 (94) (95) False
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 (81) (82) False
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 (65537) (2188) False
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 (1099511627775) (2) False
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 (29) (243) False
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 (65537) (28) False
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 (8193) (8192) False
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 (4722366482869645213698) (2189) False
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 (244) (245) False
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 (6) (2) False
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 (1099511627778) (1099511627779) False
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 (27) (1099511627776) False
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 (2186) (4722366482869645213696) False
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 (247) (8192) False
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 ((-1)) (0) False
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 (1099511627776) (244) False
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 (1099511627777) (26) False
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 (6) (4) False
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 (2189) (241) False
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 (1099511627778) (2188) False
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 (1099511627774) (1) False
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 (28) (16777216) False
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 (3) (16777216) False
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 (4722366482869645213698) (246) False
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 (65537) (65538) False
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 (4722366482869645213698) (4722366482869645213698) True
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 (1099511627776) (3) False
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 (4722366482869645213696) (66) False
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 (6) (16777215) False
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 (83) (95) False
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 (8193) (2) False
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 (244) (2188) False
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 (16777218) (81) False
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 (5) (26) False
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 (81) (66) False
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 ((-1)) ((-2)) False
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 (1) (244) True
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 (247) (4722366482869645213698) False
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 (2187) (65536) False
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 (1099511627774) ((-2)) False
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 ((-2)) (0) False
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 (82) (27) False
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 (29) (81) False
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 (4722366482869645213693) (96) False
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 (82) (81) False
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 (2) (1099511627776) False
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 (1) (246) True
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 (81) (2187) False
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 (83) (1099511627775) False
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 (4722366482869645213695) (16777217) False
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 (80) (1099511627774) False
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 (242) (243) False
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 (82) (6) False
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 (246) (81) False
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 (243) (1099511627775) False
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 (16777217) (2185) False
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 (1099511627774) (80) False
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 (6) ((-2)) False
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 (1) (8192) True
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 (1099511627777) (4722366482869645213695) False
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 (4722366482869645213695) (1099511627776) False
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 (4722366482869645213695) (4722366482869645213694) False
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 (27) (26) False
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 (83) (80) False
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 (4) (27) False
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 (29) (82) False
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 (1099511627778) (4722366482869645213693) False
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 (247) (28) False
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 (16777214) (16777215) False
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 (1099511627774) (242) False
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 (242) (3) False
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 (247) (1099511627776) False
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 (2188) (241) False
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 (246) (3) False
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 (80) (80) True
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 (16777215) (2) False
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 (66) (4722366482869645213696) False
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 (242) (96) False
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 (4722366482869645213694) (4722366482869645213694) True
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 (81) (16777215) False
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 (4722366482869645213694) (244) False
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 (96) (242) False
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 (1) (65537) True
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 (2189) (82) False
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 (246) (1099511627778) False
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 ((-2)) ((-2)) True
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 (16777215) (16777215) True
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 (4722366482869645213696) (16777216) True
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 (2187) (1099511627775) False
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 (8193) (4) False
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 ((-1)) (1099511627775) False
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 (4) (65537) False
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 (16777217) (2187) False
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 (2190) (4722366482869645213695) False
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 (240) (16777217) False
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 (26) ((-2)) False
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 (82) (4722366482869645213698) False
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 (26) (26) True
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 (4) (6) False
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 (240) (241) False
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 (1099511627778) (82) False
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 (4) (65535) False
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 (16777217) (1099511627778) False
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 (8191) (82) False
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 (16777217) (243) False
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 (96) (65537) False
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 (1099511627776) (1099511627776) True
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 (95) (96) False
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 (27) (4722366482869645213695) False
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 (244) (8191) False
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 (1099511627774) (244) False
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 (65536) (247) False
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 (243) (2189) False
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 (1099511627774) (16777215) False
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 (95) (2) False
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 (80) (3) False
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 (244) (4722366482869645213696) False
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 (4722366482869645213695) (82) False
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 (4722366482869645213695) (8193) False
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 (2190) (16777217) False
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 (247) (245) False
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 (80) (4722366482869645213694) False
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 (16777214) (27) False
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 ((-2)) (5) False
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 (1099511627779) (65536) False
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 (2187) (95) False
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 (241) (1099511627776) False
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 ((-1)) (67) False
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 (95) (95) True
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 (2190) (65536) False
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 (6) (242) False
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 (95) (4722366482869645213694) False
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 (247) (2) False
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 (241) (65536) False
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 (241) (239) False
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 (1) (1099511627778) True
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 (247) (4722366482869645213696) False
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 (244) (95) False
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 (8192) (246) False
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 (241) (66) False
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 (16777216) (65537) False
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 (244) (16777214) False
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 (97) (242) False
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 (29) (29) True
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 (3) (241) False
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 (8192) (16777216) False
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 (96) (3) False
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 (248) (2185) False
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 (241) (241) True
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 (16777215) (65536) False
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 (80) (245) False
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 (245) (95) False
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 (2187) (1099511627779) False
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 (2187) (2) False
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 (2189) (1099511627779) False
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 (67) (67) True
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 (4722366482869645213694) (4722366482869645213693) False
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 (1) (4722366482869645213695) True
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 (3) (246) False
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 (16777215) (16777214) False
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 (82) (2188) False
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 (80) (5) False
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 (80) (1099511627775) False
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 (2186) (245) False
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 (4) (2190) False
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 (4722366482869645213697) (95) False
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 (2189) (2) False
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 (67) (1099511627779) False
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 (240) (6) False
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 (4722366482869645213699) (4722366482869645213695) False
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 (4722366482869645213697) (65537) False
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 (244) (4) False
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 (81) (2) False
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 (65537) (83) False
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 (4722366482869645213696) (8192) False
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 (2190) (4722366482869645213696) False
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 (1099511627777) (1099511627778) False
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 (81) (4722366482869645213695) False
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 (8192) (8193) False
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 (246) (2188) False
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 (2189) (2190) False
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 (80) (16777216) False
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 (242) (1099511627778) False
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 (93) (93) True
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 (95) (246) False
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 (7) (7) True
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 (2190) (2190) True
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 (1099511627774) (4722366482869645213699) False
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 (241) (242) False
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 (240) (244) False
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 (248) (82) False
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 (244) (1099511627775) False
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 (65537) (82) False
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 (1099511627775) (242) False
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 (16777215) (240) False
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 (3) (244) False
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 (16777214) (16777216) False
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 (2) (27) False
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 (28) (28) True
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 (4722366482869645213696) (80) False
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 (242) (1099511627775) False
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 (247) (1099511627779) False
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 (65536) (65538) False
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 (241) (16777216) False
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 (16777216) (66) False
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 (81) (28) False
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 (2186) (16777215) False
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 (2190) (245) False
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 (1099511627776) (2191) False
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 (0) (2) False
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 ((-8)) (2) False
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 (16) ((-2)) True
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 ((-1)) (1) False
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 (0) (0) True
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 ((-1)) (2) False
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 (10) ((-3)) False
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 (3) (1000000) False
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 (101) (101) True
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 (2) (8192) False
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 (4722366482869645213695) (6) False
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 (2) (65537) False
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 (8193) (3) False
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 (3) (81) False
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 (4722366482869645213695) (16777216) False
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 (8) (8) True
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 (16777216) (4722366482869645213695) False
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 (5) (8193) False
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 (2186) (4) False
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 (8) (245) False
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 (5) (246) False
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 (65536) (4722366482869645213696) False
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 (4) (2186) False
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 (243) (65537) False
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 (28) (245) False
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 (16777216) (3) False
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 (243) (28) False
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 (8192) (245) False
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 (5) (81) False
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 (4722366482869645213695) (2186) False
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 (246) (2187) False
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 (81) (4) False
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 (6) (8193) False
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 (28) (8192) False
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 (65537) (8) False
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 (8191) (245) False
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 (244) (3) False
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 (65536) (1) False
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 (247) (2187) False
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 (65537) (2) False
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 (3) (243) False
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 (8191) (8) False
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 (2) (1) False
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 (2187) (4) False
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 (246) (4) False
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 (8190) (8191) False
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 (246) (8) False
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 (1099511627776) (4722366482869645213696) False
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 (65535) (65535) True
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 (4722366482869645213695) (2185) False
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 (245) (81) False
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 (1) (2187) True
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 (5) (2186) False
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 (1) (1099511627776) True
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 (246) (8192) False
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 (25) (26) False
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 (244) (5) False
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 (4722366482869645213694) (4722366482869645213695) False
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 (4722366482869645213695) (2187) False
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 (25) (246) False
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 (1099511627777) (2) False
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 (65536) (6) False
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 (2186) (8191) False
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 (28) (65536) False
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 (4722366482869645213696) (8) True
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 (4722366482869645213695) (5) False
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 (6) (3) False
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 (5) (65535) False
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 (3) (27) False
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 (245) (2) False
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 (243) (27) False
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 (28) (65537) False
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 (8192) (2187) False
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 (1) (8193) True
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 (2) (1099511627777) False
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 (8194) (3) False
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 (5) (8) False
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 (1099511627776) (8192) False
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 (1099511627776) (8193) False
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 (2187) (1099511627777) False
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 (4722366482869645213696) (7) False
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 (65537) (2187) False
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 (26) (3) False
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 (28) (5) False
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 (3) (4722366482869645213694) False
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 (5) (8194) False
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 (7) (6) False
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 (1099511627776) (81) False
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 (25) (3) False
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 (8192) (247) False
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 (4722366482869645213694) (3) False
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 (7) (8) False
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 (4722366482869645213695) (8194) False
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 (2) (8193) False
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 (246) (8191) False
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 (1099511627776) (2186) False
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 (243) (8192) False
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 (0) (3) False
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 (4722366482869645213694) (4722366482869645213696) False
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 (4722366482869645213694) (16777216) False
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 (7) (5) False
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 (65536) (65535) False
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 (4722366482869645213694) (2186) False
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 (7) (4) False
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 (5) (8195) False
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 (6) (8) False
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 (4722366482869645213694) (2187) False
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 (29) (5) False
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 (3) (28) False
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 (5) (8192) False
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 (2186) (1) False
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 (65537) (4722366482869645213696) False
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 (9) (8) False
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 (16777216) (1) False
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 (2187) (8195) False
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 (8190) (4722366482869645213695) False
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 (2187) (26) False
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 (1) (0) True
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 (247) (3) False
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 (5) (4722366482869645213694) False
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 (16777216) (4722366482869645213696) False
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 (247) (5) False
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 (9) (4722366482869645213694) False
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 (246) (82) False
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 (4722366482869645213695) (8195) False
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 (5) (7) False
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 (246) (2186) False
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 (25) (2186) False
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 (243) (245) False
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 (1099511627779) (2186) False
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 (8190) (27) False
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 (2187) ((-99)) False
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 (8) (65535) False
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 (10) (9) False
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 (65536) (27) False
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 (4722366482869645213694) (9) False
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 (9) (4) False
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 (29) (3) False
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 (2185) (2185) True
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 (9) (65536) False
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 (28) (8191) False
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 (65536) (3) False
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 (4722366482869645213695) (26) False
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 (25) (1) False
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 (244) (29) False
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 (0) (82) False
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 (4722366482869645213696) (5) False
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 (4722366482869645213693) (82) False
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 (4) (4722366482869645213695) False
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 (4722366482869645213695) (65535) False
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 (2187) (7) False
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 (2) (8194) False
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 (4722366482869645213695) (9) False
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 (245) (65537) False
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 (8195) (4722366482869645213696) False
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 (29) (2185) False
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 (8) (4722366482869645213695) False
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 (247) (6) False
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 ((-99)) ((-99)) True
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 (2) (7) False
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 (245) (1099511627779) False
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 (7) (2) False
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 (5) (4722366482869645213696) False
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 (8190) (7) False
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 (9) (1099511627777) False
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 (8194) (4722366482869645213696) False
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 (8195) (2187) False
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 (8) (7) False
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 (65537) (247) False
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 (6) (247) False
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 (2186) (8192) False
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 (4722366482869645213696) (65536) False
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 (4722366482869645213694) (246) False
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 (242) (245) False
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 (65538) (4722366482869645213696) False
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 (4722366482869645213695) (8) False
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 ((-99)) (4722366482869645213695) False
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 (28) (246) False
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 (6) (8194) False
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 (242) (1099511627779) False
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 (1099511627779) (2185) False
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 (243) (246) False
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 (2) (8191) False
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 ((-75)) ((-73)) False
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 (6) (1099511627778) False
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 ((-100)) (4722366482869645213695) False
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 (6) (29) False
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 (8189) (8190) False
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 (242) (65537) False
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 (2) (25) False
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 (65535) (4) False
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 (8194) (8194) True
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 (3) (25) False
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 (6) (8195) False
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 (8193) (2187) False
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 (8195) (65535) False
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 (1099511627777) (8192) False
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 (1099511627779) (1) False
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 ((-74)) ((-75)) False
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 (3) (247) False
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 (2186) (1099511627779) False
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 (6) (16777216) False
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 (4722366482869645213693) (4722366482869645213694) False
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 (2186) (6) False
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 (1099511627777) (65537) False
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 (8189) (8189) True
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 (7) (4722366482869645213693) False
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 (8191) (2188) False
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 ((-100)) ((-99)) False
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 (246) (4722366482869645213694) False
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 (245) (8) False
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 (2187) (81) False
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 (10) ((-73)) False
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 (8191) (247) False
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 (1099511627779) (1099511627779) True
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 (8194) (8193) False
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 (4722366482869645213695) (3) False
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 (8193) (8193) True
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 (8190) (65535) False
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 (2186) (8195) False
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 (82) (25) False
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 (26) (29) False
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 (65537) (8195) False
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 (8193) (8194) False
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 (4722366482869645213695) (8189) False
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 (2) (1099511627779) False
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 (4722366482869645213696) (9) False
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 (3) ((-74)) False
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 (65535) (27) False
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 (8191) (65535) False
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 (8) (4722366482869645213693) False
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 (245) (65538) False
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 (8190) (8190) True
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 (245) (26) False
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 (65536) (4722366482869645213693) False
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 (50) (50) True
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 (2) ((-73)) False
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 (6) (8192) False
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 (65536) (10) False
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 (16777216) (1099511627778) False
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 (244) (8192) False
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 (8191) (4722366482869645213693) False
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 (8192) (3) False
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 (4722366482869645213695) (65537) False
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 (8195) (8195) True
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 (4722366482869645213694) (5) False
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 (65537) (65535) False
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 (4722366482869645213696) (8195) False
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 (4722366482869645213696) (2189) False
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 (9) (8195) False
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 (2185) (4722366482869645213695) False
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 (4722366482869645213694) (2185) False
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 (7) (244) False
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 (1099511627780) ((-99)) False
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 (8191) (8191) True
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 (65535) (65537) False
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 ((-100)) (4722366482869645213694) False
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 (65539) (65538) False
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 (1) (5) True
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 (16777217) (3) False
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 (27) (65536) False
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 (9) (2) False
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 (9) (9) True
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 (8193) (6) False
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 (1099511627775) (2186) False
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 (25) (1099511627778) False
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 (3) (1) False
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 (240) (65536) False
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 (1099511627780) ((-100)) False
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 (2) (65536) False
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 (4722366482869645213696) (246) False
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 (2) (65539) False
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 (1099511627777) (65534) False
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 (29) (28) False
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 (2187) (4722366482869645213695) False
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 ((-56)) (81) False
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 ((-74)) (8192) False
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 (8) (242) False
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 (65536) (4722366482869645213694) False
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 (8) (50) False
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 (65539) (4722366482869645213695) False
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 (1099511627777) (247) False
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 (1099511627776) (16777217) False
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 (28) (3) False
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 (245) (28) False
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 (65535) (65536) False
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 (65535) (8191) False
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 (4722366482869645213696) (65535) False
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 (8192) (6) False
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 (2) (247) False
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 (246) (1) False
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 ((-72)) ((-73)) False
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 (2187) (65535) False
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 (8194) (8190) False
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 (65534) (6) False
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 (2186) (8) False
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 (8193) (2188) False
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 (50) (242) False
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 (8195) (11) False
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 (245) ((-72)) False
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 (8193) ((-16)) False
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 (246) (1099511627779) False
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 (8190) (4) False
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 (246) (9) False
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 (4722366482869645213695) (8191) False
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 (16777216) (8191) False
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 (244) (65538) False
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 (8193) (1099511627775) False
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 (1099511627778) (1) False
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 (241) ((-99)) False
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 (5) (2187) False
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 (6) (246) False
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 (1099511627779) (1099511627780) False
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 (65537) (8192) False
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 (2185) (2187) False
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 (4) (8191) False
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 ((-101)) (4722366482869645213695) False
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 ((-71)) ((-73)) False
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 (29) (30) False
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 (8191) ((-100)) False
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 ((-72)) (6) False
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 (1099511627777) (2186) False
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 (8190) (3) False
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 (8194) (16777217) False
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 ((-99)) (65535) False
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 (2) (4722366482869645213696) False
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 (7) (65536) False
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 (8190) (2187) False
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 (26) (4) False
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 (65534) (246) False
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 (1099511627780) (245) False
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 (51) (242) False
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 (65536) (29) False
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 (4) (1) False
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 (2188) ((-99)) False
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 ((-71)) (2187) False
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 (8) (28) False
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 (2187) ((-72)) False
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 (11) (2185) False
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 (4722366482869645213695) (1099511627780) False
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 (4722366482869645213697) (82) False
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 (1099511627775) (4722366482869645213695) False
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 ((-56)) (245) False
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 (1099511627780) ((-16)) False
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 (243) ((-70)) False
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 (1099511627775) (65536) False
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 (1099511627778) (5) False
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 (47) (82) False
  putStrLn "ok 903 HEP_OK_TOKEN"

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
